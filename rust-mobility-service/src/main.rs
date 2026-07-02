use axum::{
    routing::{get, post},
    Router,
};

use tower_http::cors::CorsLayer;
use tower_http::cors::Any;
use rand::seq::SliceRandom;

use axum::extract::{Path, State};
use uuid::Uuid;
use tokio::time::{sleep, Duration};
use reqwest;
use axum::Json;
use serde::{Deserialize, Serialize};
use std::sync::Arc;
use tokio::sync::Mutex;
mod driver;
mod ride_request;

use driver::Driver;
use ride_request::RideRequest;



#[derive(Clone)]
struct AppState {
    drivers: Arc<Mutex<Vec<Driver>>>,
    ride_requests: Arc<Mutex<Vec<RideRequest>>>,
}

#[derive(Debug, Deserialize, Serialize)]
struct SearchRequest {
     #[serde(rename = "journeyId")]
     journey_id: String,
}

#[derive(Debug, Deserialize, Serialize)]
struct ConfirmRequest {
    #[serde(rename = "journeyId")]
    journey_id: String,
}


#[derive(Debug, Deserialize, Serialize)]
struct StatusRequest {
    #[serde(rename = "journeyId")]
    journey_id: String,
}

#[derive(Debug, Deserialize, Serialize)]
struct CancelRequest {
    #[serde(rename = "journeyId")]
    journey_id: String,
}

#[derive(Debug, Deserialize)]
struct RegisterDriverRequest {
    driver_name: String,
    vehicle_number: String,
    vehicle_type: String,
}

#[derive(Clone, Serialize)]
struct RideRequestResponse {
    request_id: String,
    journey_id: String,
}

#[derive(Debug, Deserialize)]
struct AcceptRidePath {
    request_id: String,
    driver_id: String,
}


#[tokio::main]
async fn main() {

    let state = AppState {
        drivers: Arc::new(Mutex::new(vec![
            Driver {
                driver_id: Uuid::new_v4().to_string(),
                driver_name: "Rahul".to_string(),
                vehicle_number: "DL01AB1234".to_string(),
                vehicle_type: "Sedan".to_string(),
                status: "ONLINE".to_string(),
            },

            Driver {
                driver_id: Uuid::new_v4().to_string(),
                driver_name: "Amit".to_string(),
                vehicle_number: "DL02AB5678".to_string(),
                vehicle_type: "SUV".to_string(),
                status: "ONLINE".to_string(),
            },

            Driver {
                driver_id: Uuid::new_v4().to_string(),
                driver_name: "Priya".to_string(),
                vehicle_number: "DL03AB9999".to_string(),
                vehicle_type: "Mini".to_string(),
                status: "ONLINE".to_string(),
            }
        ])),
        ride_requests: Arc::new(Mutex::new(vec![])),
    };

    let app = Router::new()
        .route("/", get(root))
        .route("/search", post(search))
        .route("/confirm", post(confirm))
        .route("/accept-ride", post(accept_ride))
        .route("/start-ride", post(start_ride))
        .route("/complete-ride", post(complete_ride))
        .route("/cancel", post(cancel))
        .route("/drivers", post(register_driver))
        .route("/drivers", get(list_drivers))
        .route("/drivers/:driver_id/online", post(driver_online))
        .route("/drivers/:driver_id/offline", post(driver_offline))
        .route("/ride-requests", get(list_ride_requests))
        .route("/ride-requests/:request_id/accept/:driver_id",post(accept_ride_request))
        .layer(
        CorsLayer::new()
            .allow_origin(Any)
            .allow_methods(Any)
            .allow_headers(Any),
        )
        .with_state(state);

    println!("Rust Mobility Service running on :9001");

    let listener =
        tokio::net::TcpListener::bind("0.0.0.0:9001")
            .await
            .unwrap();

    axum::serve(listener, app)
        .await
        .unwrap();
}

async fn root() -> &'static str {
    "Rust Mobility Service"
}

async fn search(
    State(state): State<AppState>,
    Json(payload): Json<SearchRequest>,
) -> &'static str {

    println!("Received /search request");
    println!("Journey ID = {}", payload.journey_id);

    let drivers =
        state.drivers.lock().await;

    let online_drivers: Vec<Driver> =
        drivers
            .iter()
            .filter(|d| d.status == "ONLINE")
            .cloned()
            .collect();

    drop(drivers);

    let driver =
        match online_drivers
            .choose(&mut rand::thread_rng())
            .cloned()
        {
            Some(driver) => driver,

            None => {
                println!("No online drivers available");
                return "NO_DRIVER";
            }
        };

    let journey_id =
        payload.journey_id.clone();

    let driver_id =
        driver.driver_id.clone();

    let driver_name =
        driver.driver_name.clone();

    let vehicle_type =
        driver.vehicle_type.clone();

    tokio::spawn(async move {

        sleep(Duration::from_secs(3)).await;

        let client =
            reqwest::Client::new();

        let response = client
            .post("http://localhost:8080/on-search")
            .json(
                &serde_json::json!({
                    "journeyId": journey_id,
                    "driverId": driver_id,
                    "driverName": driver_name,
                    "vehicleType": vehicle_type,
                    "etaMinutes": 5
                })
            )
            .send()
            .await;

        match response {

            Ok(_) => {
                println!("on-search callback sent");
            }

            Err(error) => {
                println!(
                    "callback failed: {:?}",
                    error
                );
            }
        }
    });

    "ACK"
}

async fn confirm(
    State(state): State<AppState>,
    Json(payload): Json<ConfirmRequest>,
) -> &'static str {

    println!(
        "Received /confirm for {}",
        payload.journey_id
    );

    let ride_request = RideRequest {
        request_id: Uuid::new_v4().to_string(),
        journey_id: payload.journey_id.clone(),
    };

    state
        .ride_requests
        .lock()
        .await
        .push(ride_request);

    println!("Ride request created");

    "ACK"
}


async fn accept_ride(
    Json(payload): Json<StatusRequest>,
) -> &'static str {

    let client = reqwest::Client::new();

    let _ = client
        .post("http://localhost:8080/on-status")
        .json(
            &serde_json::json!({
                "journeyId": payload.journey_id,
                "status": "DRIVER_ACCEPTED"
            })
        )
        .send()
        .await;

    "ACK"
}




async fn start_ride(
    Json(payload): Json<StatusRequest>,
) -> &'static str {

    let client = reqwest::Client::new();

    let _ = client
        .post("http://localhost:8080/on-status")
        .json(
            &serde_json::json!({
                "journeyId": payload.journey_id,
                "status": "RIDE_STARTED"
            })
        )
        .send()
        .await;

    "ACK"
}   




async fn complete_ride(
    Json(payload): Json<StatusRequest>,
) -> &'static str {

    let client = reqwest::Client::new();

    let _ = client
        .post("http://localhost:8080/on-status")
        .json(
            &serde_json::json!({
                "journeyId": payload.journey_id,
                "status": "RIDE_COMPLETED"
            })
        )
        .send()
        .await;

    "ACK"
}


async fn cancel(
    Json(payload): Json<CancelRequest>,
) -> &'static str {

    let client =
        reqwest::Client::new();

    let _ = client
        .post("http://localhost:8080/on-cancel")
        .json(
            &serde_json::json!({
                "journeyId": payload.journey_id
            })
        )
        .send()
        .await;

    "ACK"
}



async fn register_driver(
    State(state): State<AppState>,
    Json(payload): Json<RegisterDriverRequest>,
) -> Json<Driver> {

    let driver = Driver {
        driver_id: Uuid::new_v4().to_string(),
        driver_name: payload.driver_name,
        vehicle_number: payload.vehicle_number,
        vehicle_type: payload.vehicle_type,
        status: "OFFLINE".to_string(),
    };

    state
        .drivers
        .lock()
        .await
        .push(driver.clone());

    Json(driver)
}


async fn list_drivers(
    State(state): State<AppState>,
) -> Json<Vec<Driver>> {

    let drivers =
        state
            .drivers
            .lock()
            .await
            .clone();

    Json(drivers)
}


async fn driver_online(
    Path(driver_id): Path<String>,
    State(state): State<AppState>,
) -> &'static str {

    let mut drivers =
        state.drivers.lock().await;

    for driver in drivers.iter_mut() {

        if driver.driver_id == driver_id {

            driver.status =
                "ONLINE".to_string();
        }
    }

    "OK"
}



async fn driver_offline(
    Path(driver_id): Path<String>,
    State(state): State<AppState>,
) -> &'static str {

    let mut drivers =
        state.drivers.lock().await;

    for driver in drivers.iter_mut() {

        if driver.driver_id == driver_id {

            driver.status =
                "OFFLINE".to_string();
        }
    }

    "OK"
}



async fn list_ride_requests(
    State(state): State<AppState>,
) -> Json<Vec<RideRequestResponse>> {

    let requests =
        state.ride_requests.lock().await;

    let response =
        requests
            .iter()
            .map(|r| RideRequestResponse {
                request_id: r.request_id.clone(),
                journey_id: r.journey_id.clone(),
            })
            .collect();

    Json(response)
}



async fn accept_ride_request(
    Path(path): Path<AcceptRidePath>,
    State(state): State<AppState>,
) -> &'static str {

    let mut requests =
        state.ride_requests.lock().await;

    let maybe_request =
        requests
            .iter()
            .find(|r| r.request_id == path.request_id)
            .cloned();

    match maybe_request {

        None => {
            return "Ride Request Not Found";
        }

        Some(request) => {

            let client =
                reqwest::Client::new();

            let _ = client
                .post("http://localhost:8080/on-confirm")
                .json(
                    &serde_json::json!({
                        "journeyId": request.journey_id,
                        "driverId": path.driver_id
                    })
                )
                .send()
                .await;


            let _ = client
                .post("http://localhost:8080/on-status")
                .json(
                    &serde_json::json!({
                        "journeyId": request.journey_id,
                        "status": "DRIVER_ACCEPTED"
                    })
                )
                .send()
                .await;

            requests.retain(|r|
                r.request_id != path.request_id
            );

            println!(
                "Ride accepted by driver {}",
                path.driver_id
            );

            "ACK"
        }
    }
}