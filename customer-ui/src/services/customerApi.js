const API_BASE = "http://localhost:8080";

export async function searchRide(pickupLocation, destination) {
  const response = await fetch(`${API_BASE}/search`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      pickupLocation,
      destination,
    }),
  });

  return response.json();
}

export async function getJourney(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}`);

  return response.json();
}

export async function getJourneyEvents(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/events`);

  return response.json();
}

export async function getOffer(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/offer`);

  return response.json();
}

export async function selectOffer(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/select`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify({}),
  });

  return response.json();
}

export async function confirmRide(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/confirm`, {
    method: "POST",
  });

  return response.json();
}
