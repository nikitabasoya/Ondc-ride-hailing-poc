use axum::response::IntoResponse;

pub async fn root() -> impl IntoResponse {
    "Rust Mobility Service"
}
