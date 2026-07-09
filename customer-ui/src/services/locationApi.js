const API_KEY = import.meta.env.VITE_GEOAPIFY_API_KEY;

const BASE_URL = "https://api.geoapify.com/v1/geocode/autocomplete";

const cache = new Map();

let controller = null;

export async function searchLocations(query) {
  const text = query.trim();

  if (text.length < 3) {
    return [];
  }

  const cacheKey = text.toLowerCase();

  if (cache.has(cacheKey)) {
    return cache.get(cacheKey);
  }

  if (controller) {
    controller.abort();
  }

  controller = new AbortController();

  try {
    const response = await fetch(
      `${BASE_URL}?text=${encodeURIComponent(
        text,
      )}&filter=countrycode:in&limit=5&format=json&apiKey=${API_KEY}`,
      {
        signal: controller.signal,
      },
    );

    if (!response.ok) {
      throw new Error("Unable to fetch locations.");
    }

    const data = await response.json();

    const locations = (data.results || []).map((location) => ({
      id: location.place_id ?? `${location.lat}-${location.lon}`,

      name:
        location.formatted ||
        location.address_line1 ||
        location.city ||
        "Unknown Location",

      latitude: location.lat,

      longitude: location.lon,

      city: location.city ?? "",

      state: location.state ?? "",
    }));

    cache.set(cacheKey, locations);

    return locations;
  } catch (error) {
    if (error.name !== "AbortError") {
      console.error("Geoapify:", error);
    }

    return [];
  }
}
