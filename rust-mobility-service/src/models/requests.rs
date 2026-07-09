use serde::{Deserialize, Serialize};

#[derive(Debug, Deserialize, Serialize)]
pub struct SearchRequest {
    #[serde(rename = "journeyId")]
    pub journey_id: String,
}

#[derive(Debug, Deserialize, Serialize)]
pub struct ConfirmRequest {
    #[serde(rename = "journeyId")]
    pub journey_id: String,
}

#[derive(Debug, Deserialize, Serialize)]
pub struct StatusRequest {
    #[serde(rename = "journeyId")]
    pub journey_id: String,
}

#[derive(Debug, Deserialize, Serialize)]
pub struct CancelRequest {
    #[serde(rename = "journeyId")]
    pub journey_id: String,
}

#[derive(Debug, Deserialize)]
pub struct RegisterDriverRequest {
    pub driver_name: String,
    pub vehicle_number: String,
    pub vehicle_type: String,
}

#[derive(Clone, Serialize)]
pub struct RideRequestResponse {
    pub request_id: String,
    pub journey_id: String,
}

#[derive(Debug, Deserialize)]
pub struct AcceptRidePath {
    pub request_id: String,
    pub driver_id: String,
}
