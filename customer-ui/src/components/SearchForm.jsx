import { useState } from "react";

function SearchForm({ onSearch }) {
  const [pickup, setPickup] = useState("");
  const [destination, setDestination] = useState("");

  const handleSubmit = (e) => {
    e.preventDefault();

    onSearch({
      pickupLocation: pickup,
      destination: destination,
    });
  };

  return (
    <form onSubmit={handleSubmit}>
      <h2>Find a Ride</h2>

      <div>
        <input
          type="text"
          placeholder="Pickup Location"
          value={pickup}
          onChange={(e) => setPickup(e.target.value)}
        />
      </div>

      <div>
        <input
          type="text"
          placeholder="Destination"
          value={destination}
          onChange={(e) => setDestination(e.target.value)}
        />
      </div>

      <button type="submit">Search Ride</button>
    </form>
  );
}

export default SearchForm;
