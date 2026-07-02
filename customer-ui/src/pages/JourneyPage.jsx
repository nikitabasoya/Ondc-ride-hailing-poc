import { useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import {
  getJourney,
  getJourneyEvents,
  selectOffer,
  confirmRide,
} from "../services/customerApi";

function JourneyPage() {
  const { journeyId } = useParams();

  const [journey, setJourney] = useState(null);
  const [events, setEvents] = useState([]);

  useEffect(() => {
    document.title = "Customer Portal";
    loadJourney();

    const interval = setInterval(() => {
      loadJourney();
    }, 2000);

    return () => clearInterval(interval);
  }, []);

  const loadJourney = async () => {
    const data = await getJourney(journeyId);
    setJourney(data);

    const eventData = await getJourneyEvents(journeyId);
    setEvents(eventData.events);
  };

  const handleSelectOffer = async () => {
    await selectOffer(journeyId);
    await loadJourney();
  };

  const handleConfirmRide = async () => {
    await confirmRide(journeyId);
    await loadJourney();
  };

  if (!journey) {
    return <div>Loading...</div>;
  }

  return (
    <div>
      <h1>Journey Details</h1>

      <p>
        <strong>Journey ID:</strong> {journey.responseJourneyId}
      </p>

      <p>
        <strong>Pickup:</strong> {journey.responsePickupLocation}
      </p>

      <p>
        <strong>Destination:</strong> {journey.responseDestination}
      </p>

      <p>
        <strong>State:</strong> {journey.responseState}
      </p>

      {journey.responseState === "OfferReceived" && (
        <button onClick={handleSelectOffer}>Select Offer</button>
      )}

      {journey.responseState === "OfferSelected" && (
        <button onClick={handleConfirmRide}>Confirm Ride</button>
      )}

      <h2>Journey Timeline</h2>

      <ul>
        {events.map((event, index) => (
          <li key={index}>{event}</li>
        ))}
      </ul>
    </div>
  );
}

export default JourneyPage;
