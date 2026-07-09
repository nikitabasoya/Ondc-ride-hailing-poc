use axum::{
    Json,
    extract::{Path, State},
};

use uuid::Uuid;

use crate::{
    models::{
        requests::{
            AcceptRidePath, CancelRequest, ConfirmRequest, RideRequestResponse, StatusRequest,
        },
        ride_request::RideRequest,
    },
    services::callback_service::{send_on_cancel, send_on_confirm, send_on_status},
    state::AppState,
};

pub async fn confirm(
    State(state): State<AppState>,
    Json(payload): Json<ConfirmRequest>,
) -> &'static str {
    println!("Received /confirm for {}", payload.journey_id);

    let ride_request = RideRequest {
        request_id: Uuid::new_v4().to_string(),
        journey_id: payload.journey_id.clone(),
    };

    state.ride_requests.lock().await.push(ride_request);

    println!("Ride request created");

    "ACK"
}

pub async fn accept_ride(Json(payload): Json<StatusRequest>) -> &'static str {
    send_on_status(payload.journey_id, "DRIVER_ACCEPTED").await;

    "ACK"
}

pub async fn start_ride(Json(payload): Json<StatusRequest>) -> &'static str {
    send_on_status(payload.journey_id, "RIDE_STARTED").await;

    "ACK"
}

pub async fn complete_ride(Json(payload): Json<StatusRequest>) -> &'static str {
    send_on_status(payload.journey_id, "RIDE_COMPLETED").await;

    "ACK"
}

pub async fn cancel(Json(payload): Json<CancelRequest>) -> &'static str {
    send_on_cancel(payload.journey_id).await;

    "ACK"
}

pub async fn list_ride_requests(State(state): State<AppState>) -> Json<Vec<RideRequestResponse>> {
    let requests = state.ride_requests.lock().await;

    let response = requests
        .iter()
        .map(|request| RideRequestResponse {
            request_id: request.request_id.clone(),
            journey_id: request.journey_id.clone(),
        })
        .collect();

    Json(response)
}

pub async fn accept_ride_request(
    Path(path): Path<AcceptRidePath>,
    State(state): State<AppState>,
) -> &'static str {
    let mut requests = state.ride_requests.lock().await;

    let maybe_request = requests
        .iter()
        .find(|request| request.request_id == path.request_id)
        .cloned();

    match maybe_request {
        None => "Ride Request Not Found",

        Some(request) => {
            send_on_confirm(request.journey_id.clone(), path.driver_id.clone()).await;

            send_on_status(request.journey_id, "DRIVER_ACCEPTED").await;

            requests.retain(|request| request.request_id != path.request_id);

            println!("Ride accepted by driver {}", path.driver_id);

            "ACK"
        }
    }
}
