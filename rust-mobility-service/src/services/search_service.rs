use tokio::time::{Duration, sleep};

use crate::{
    models::{ requests::SearchRequest},
    services::callback_service,
    state::AppState,
};

pub async fn search(state: AppState, request: SearchRequest) -> &'static str {
    println!("Received /search request");
    println!("Journey ID = {}", request.journey_id);

    let drivers = state.drivers.lock().await;

    let driver = drivers
        .iter()
        .find(|driver| driver.status == "ONLINE" && driver.driver_name == "Rahul Sharma")
        .cloned();

    drop(drivers);

    let driver = match driver {
        Some(driver) => driver,
        None => {
            println!("Rahul Sharma is offline");
            return "NO_DRIVER";
        }
    };

    let journey_id = request.journey_id.clone();

    let driver_id = driver.driver_id.clone();
    let driver_name = driver.driver_name.clone();
    let vehicle_type = driver.vehicle_type.clone();

    tokio::spawn(async move {
        sleep(Duration::from_secs(3)).await;

        callback_service::send_on_search(journey_id, driver_id, driver_name, vehicle_type, 5).await;
    });

    "ACK"
}
