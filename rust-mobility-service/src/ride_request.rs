use serde::{Deserialize, Serialize};

#[derive(Clone, Serialize, Deserialize)]
pub struct RideRequest {
    pub request_id: String,
    pub journey_id: String,
}