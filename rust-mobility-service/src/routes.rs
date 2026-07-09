use axum::{
    Router,
    routing::{get, post},
};

use tower_http::cors::{Any, CorsLayer};

use crate::{
    handlers::{
        driver_handler::{driver_offline, driver_online, list_drivers, register_driver},
        health_handler::root,
        ride_handler::{
            accept_ride, accept_ride_request, cancel, complete_ride, confirm, list_ride_requests,
            start_ride,
        },
        search_handler::search,
    },
    state::AppState,
};

pub fn create_router(state: AppState) -> Router {
    Router::new()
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
        .route(
            "/ride-requests/:request_id/accept/:driver_id",
            post(accept_ride_request),
        )
        .layer(
            CorsLayer::new()
                .allow_origin(Any)
                .allow_methods(Any)
                .allow_headers(Any),
        )
        .with_state(state)
}
