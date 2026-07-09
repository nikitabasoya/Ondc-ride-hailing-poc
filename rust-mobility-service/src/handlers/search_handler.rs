use axum::{Json, extract::State};

use crate::{models::requests::SearchRequest, services::search_service, state::AppState};

pub async fn search(
    State(state): State<AppState>,
    Json(request): Json<SearchRequest>,
) -> &'static str {
    search_service::search(state, request).await
}
