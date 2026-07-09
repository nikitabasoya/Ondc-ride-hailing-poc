const API_BASE = "http://localhost:8080";

function buildSearchRequest(pickupLocation, destinationLocation) {
  return {
    context: {
      domain: "ONDC:TRV10",

      action: "search",

      country: "IND",

      city: "std:080",

      coreVersion: "2.0.0",

      bapId: "customer-ui",

      bapUri: "http://localhost:5173",

      bppId: null,

      bppUri: null,

      transactionId: crypto.randomUUID(),

      messageId: crypto.randomUUID(),

      timestamp: new Date().toISOString(),

      ttl: "PT30S",
    },

    message: {
      pickupLocation,
      destinationLocation,
    },
  };
}

async function handleResponse(response) {
  if (!response.ok) {
    throw new Error(await response.text());
  }

  return response.json();
}

export async function searchRide(pickupLocation, destinationLocation) {
  const response = await fetch(`${API_BASE}/search`, {
    method: "POST",

    headers: {
      "Content-Type": "application/json",
    },

    body: JSON.stringify(
      buildSearchRequest(pickupLocation, destinationLocation),
    ),
  });

  return handleResponse(response);
}

export async function getJourney(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}`);

  return handleResponse(response);
}

export async function getJourneyEvents(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/events`);

  return handleResponse(response);
}

export async function getOffer(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/offer`);

  return handleResponse(response);
}

export async function selectOffer(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/select`, {
    method: "POST",

    headers: {
      "Content-Type": "application/json",
    },

    body: JSON.stringify({}),
  });

  return handleResponse(response);
}

export async function confirmRide(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/confirm`, {
    method: "POST",
  });

  return handleResponse(response);
}

export async function cancelRide(journeyId) {
  const response = await fetch(`${API_BASE}/journeys/${journeyId}/cancel`, {
    method: "POST",
  });

  if (!response.ok) {
    throw new Error(await response.text());
  }

  return response.text();
}
