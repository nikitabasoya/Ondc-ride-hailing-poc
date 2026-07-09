use serde::{Deserialize, Serialize};

#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct RideRequest {
    pub request_id: String,
    pub journey_id: String,
}
