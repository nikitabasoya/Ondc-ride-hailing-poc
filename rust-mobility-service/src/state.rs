use std::sync::Arc;

use tokio::sync::Mutex;
use uuid::Uuid;

use crate::models::{
    driver::Driver,
    ride_request::RideRequest,
};

#[derive(Clone)]
pub struct AppState {
    pub drivers: Arc<Mutex<Vec<Driver>>>,
    pub ride_requests: Arc<Mutex<Vec<RideRequest>>>,
}

pub fn create_app_state() -> AppState {
    AppState {
        drivers: Arc::new(Mutex::new(vec![Driver {
            driver_id: Uuid::new_v4().to_string(),
            driver_name: "Rahul Sharma".to_string(),
            vehicle_number: "DL 8C AB 4821".to_string(),
            vehicle_type: "Maruti Suzuki Dzire Tour S".to_string(),
            status: "ONLINE".to_string(),
        }])),
        ride_requests: Arc::new(Mutex::new(vec![])),
    }
}