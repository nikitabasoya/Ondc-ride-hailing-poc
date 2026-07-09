use serde::{Deserialize, Serialize};

#[derive(Clone, Debug, Serialize, Deserialize)]
pub struct Driver {
    pub driver_id: String,
    pub driver_name: String,
    pub vehicle_number: String,
    pub vehicle_type: String,
    pub status: String,
}
