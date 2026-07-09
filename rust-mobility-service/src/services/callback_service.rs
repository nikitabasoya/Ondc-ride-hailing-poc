use reqwest::Client;

pub async fn send_on_search(
    journey_id: String,
    driver_id: String,
    driver_name: String,
    vehicle_type: String,
    eta_minutes: i32,
) {
    let client = Client::new();

    let response = client
        .post("http://localhost:8080/on-search")
        .json(&serde_json::json!({
            "journeyId": journey_id,
            "driverId": driver_id,
            "driverName": driver_name,
            "vehicleType": vehicle_type,
            "etaMinutes": eta_minutes
        }))
        .send()
        .await;

    match response {
        Ok(_) => {
            println!("✓ on-search callback sent");
        }

        Err(error) => {
            println!("✗ on-search callback failed: {:?}", error);
        }
    }
}

pub async fn send_on_confirm(journey_id: String, driver_id: String) {
    let client = Client::new();

    let response = client
        .post("http://localhost:8080/on-confirm")
        .json(&serde_json::json!({
            "journeyId": journey_id,
            "driverId": driver_id
        }))
        .send()
        .await;

    match response {
        Ok(_) => {
            println!("✓ on-confirm callback sent");
        }

        Err(error) => {
            println!("✗ on-confirm callback failed: {:?}", error);
        }
    }
}

pub async fn send_on_status(journey_id: String, status: &str) {
    let client = Client::new();

    let response = client
        .post("http://localhost:8080/on-status")
        .json(&serde_json::json!({
            "journeyId": journey_id,
            "status": status
        }))
        .send()
        .await;

    match response {
        Ok(_) => {
            println!("✓ on-status callback sent");
        }

        Err(error) => {
            println!("✗ on-status callback failed: {:?}", error);
        }
    }
}

pub async fn send_on_cancel(journey_id: String) {
    let client = Client::new();

    let response = client
        .post("http://localhost:8080/on-cancel")
        .json(&serde_json::json!({
            "journeyId": journey_id
        }))
        .send()
        .await;

    match response {
        Ok(_) => {
            println!("✓ on-cancel callback sent");
        }

        Err(error) => {
            println!("✗ on-cancel callback failed: {:?}", error);
        }
    }
}
