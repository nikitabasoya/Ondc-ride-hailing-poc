import { useCallback, useState } from "react";
import LocationAutocomplete from "./LocationAutocomplete";

function SearchForm({ loading, onSearch }) {
  const [pickup, setPickup] = useState(null);
  const [destination, setDestination] = useState(null);
  const [error, setError] = useState("");

  const handleSearch = useCallback(() => {
    if (!pickup) {
      setError("Please select a pickup location.");
      return;
    }

    if (!destination) {
      setError("Please select a destination.");
      return;
    }

    if (pickup.name.toLowerCase() === destination.name.toLowerCase()) {
      setError("Pickup and destination cannot be the same.");
      return;
    }

    setError("");

    onSearch({
      pickup,
      destination,
    });
  }, [pickup, destination, onSearch]);

  return (
    <>
      <div className="search-card">
        <LocationAutocomplete
          placeholder="📍 Pickup Location"
          value={pickup}
          onSelect={setPickup}
        />

        <LocationAutocomplete
          placeholder="🏁 Destination"
          value={destination}
          onSelect={setDestination}
        />

        <button disabled={loading} onClick={handleSearch}>
          {loading ? "⏳ Searching..." : "Search Ride"}
        </button>
      </div>

      {error && <div className="search-error">{error}</div>}
    </>
  );
}

export default SearchForm;
