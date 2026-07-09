use axum::{
    Json,
    extract::{Path, State},
};

use crate::{
    models::{driver::Driver, requests::RegisterDriverRequest},
    services::driver_service,
    state::AppState,
};

pub async fn register_driver(
    State(state): State<AppState>,
    Json(request): Json<RegisterDriverRequest>,
) -> Json<Driver> {
    Json(driver_service::register_driver(state, request).await)
}

pub async fn list_drivers(State(state): State<AppState>) -> Json<Vec<Driver>> {
    Json(driver_service::list_drivers(state).await)
}

pub async fn driver_online(
    Path(driver_id): Path<String>,
    State(state): State<AppState>,
) -> &'static str {
    driver_service::driver_online(state, driver_id).await
}

pub async fn driver_offline(
    Path(driver_id): Path<String>,
    State(state): State<AppState>,
) -> &'static str {
    driver_service::driver_offline(state, driver_id).await
}
