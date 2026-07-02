const API_BASE = "http://localhost:9001";

export async function getDrivers() {
  const response = await fetch(`${API_BASE}/drivers`);

  return response.json();
}

export async function getRideRequests() {
  const response = await fetch(`${API_BASE}/ride-requests`);

  return response.json();
}

export async function acceptRideRequest(requestId, driverId) {
  const response = await fetch(
    `${API_BASE}/ride-requests/${requestId}/accept/${driverId}`,
    {
      method: "POST",
    },
  );

  return response.text();
}

export async function startRide(journeyId) {
  const response = await fetch("http://localhost:9001/start-ride", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      journeyId,
    }),
  });

  return response.text();
}

export async function completeRide(journeyId) {
  const response = await fetch("http://localhost:9001/complete-ride", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      journeyId,
    }),
  });

  return response.text();
}

export async function cancelRide(journeyId) {
  const response = await fetch("http://localhost:9001/cancel", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      journeyId,
    }),
  });

  return response.text();
}
