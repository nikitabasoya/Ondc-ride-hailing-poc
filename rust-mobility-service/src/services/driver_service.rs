use uuid::Uuid;

use crate::{
    models::{driver::Driver, requests::RegisterDriverRequest},
    state::AppState,
};

pub async fn register_driver(state: AppState, request: RegisterDriverRequest) -> Driver {
    let driver = Driver {
        driver_id: Uuid::new_v4().to_string(),
        driver_name: request.driver_name,
        vehicle_number: request.vehicle_number,
        vehicle_type: request.vehicle_type,
        status: "OFFLINE".to_string(),
    };

    state.drivers.lock().await.push(driver.clone());

    driver
}

pub async fn list_drivers(state: AppState) -> Vec<Driver> {
    state.drivers.lock().await.clone()
}

pub async fn driver_online(state: AppState, driver_id: String) -> &'static str {
    let mut drivers = state.drivers.lock().await;

    for driver in drivers.iter_mut() {
        if driver.driver_id == driver_id {
            driver.status = "ONLINE".to_string();
        }
    }

    "OK"
}

pub async fn driver_offline(state: AppState, driver_id: String) -> &'static str {
    let mut drivers = state.drivers.lock().await;

    for driver in drivers.iter_mut() {
        if driver.driver_id == driver_id {
            driver.status = "OFFLINE".to_string();
        }
    }

    "OK"
}
