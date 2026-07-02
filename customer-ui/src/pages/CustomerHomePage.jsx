import { useState, useEffect } from "react";
import "../styles/customer.css";

import JourneyProgress from "../components/JourneyProgress";

import {
  searchRide,
  getJourney,
  getJourneyEvents,
  getOffer,
  selectOffer,
  confirmRide,
} from "../services/customerApi";

function CustomerHomePage() {
  const [pickup, setPickup] = useState("");
  const [destination, setDestination] = useState("");

  const [journeyId, setJourneyId] = useState(null);
  const [journey, setJourney] = useState(null);
  const [events, setEvents] = useState([]);
  const [offer, setOffer] = useState(null);

  const handleSearchRide = async () => {
    try {
      const response = await searchRide(pickup, destination);

      setJourneyId(response.journeyId);
    } catch (error) {
      console.error(error);
    }
  };

  useEffect(() => {
    document.title = "User Portal";

    if (!journeyId) return;

    loadJourney();

    const interval = setInterval(loadJourney, 2000);

    return () => clearInterval(interval);
  }, [journeyId]);

  const loadJourney = async () => {
    try {
      const journeyData = await getJourney(journeyId);

      setJourney(journeyData);

      const eventData = await getJourneyEvents(journeyId);

      setEvents(eventData.events);

      try {
        const offerData = await getOffer(journeyId);

        setOffer(offerData);
      } catch {
        setOffer(null);
      }
    } catch (error) {
      console.error(error);
    }
  };

  const handleSelectOffer = async () => {
    try {
      await selectOffer(journeyId);

      await loadJourney();
    } catch (error) {
      console.error(error);
    }
  };

  const handleConfirmRide = async () => {
    try {
      await confirmRide(journeyId);

      await loadJourney();
    } catch (error) {
      console.error(error);
    }
  };

  const state = journey?.responseState;

  return (
    <div className="dashboard">
      <div className="main-layout">
        <JourneyProgress events={events} />

        <div className="dashboard-content">
          <header className="topbar">
            <h2>🚖 ONDC Ride</h2>

            <div className="profile">👤 Nikita Basoya</div>
          </header>

          <section className="content-section">
            <div className="hero-card">
              <div
                style={{
                  display: "flex",
                  justifyContent: "space-between",
                  alignItems: "center",
                  marginBottom: "25px",
                }}
              >
                <div>
                  <h1
                    style={{
                      fontSize: "42px",
                      lineHeight: "1.2",
                      whiteSpace: "nowrap",
                    }}
                  >
                    Welcome back, Nikita 👋
                  </h1>

                  <p>Ready for your next ride?</p>
                </div>

                <div
                  style={{
                    textAlign: "right",
                  }}
                >
                  <h3>Premium Customer</h3>

                  <p>ONDC Mobility Network</p>
                </div>
              </div>

              <div className="search-card">
                <input
                  placeholder="📍 Pickup Location"
                  value={pickup}
                  onChange={(e) => setPickup(e.target.value)}
                />

                <input
                  placeholder="🏁 Destination"
                  value={destination}
                  onChange={(e) => setDestination(e.target.value)}
                />

                <button onClick={handleSearchRide}>Search Ride</button>
              </div>
            </div>
          </section>

          {journey && (
            <>
              <section className="content-section">
                <h2>Current Journey</h2>

                <div className="info-card">
                  <p>
                    <strong>Journey ID:</strong> {journey.responseJourneyId}
                  </p>

                  <p>
                    <strong>Pickup:</strong> {journey.responsePickupLocation}
                  </p>

                  <p>
                    <strong>Destination:</strong> {journey.responseDestination}
                  </p>

                  <hr style={{ margin: "20px 0" }} />

                  <p>
                    <strong>Status:</strong> {journey.responseState}
                  </p>

                  <p>
                    <strong>Driver:</strong>{" "}
                    {offer?.responseDriverName || "Waiting for assignment"}
                  </p>

                  <p>
                    <strong>Vehicle:</strong>{" "}
                    {offer?.responseVehicleType || "-"}
                  </p>

                  <p>
                    <strong>ETA:</strong>{" "}
                    {offer?.responseEtaMinutes
                      ? `${offer.responseEtaMinutes} min`
                      : "-"}
                  </p>
                </div>
              </section>

              <section className="content-section">
                <h2>Ride Lifecycle</h2>

                <div className="status-banner">
                  {state === "Searching" && "🔍 Searching nearby drivers..."}

                  {state === "OfferReceived" &&
                    "💰 Offer received from provider"}

                  {state === "OfferSelected" && "✅ Offer selected"}

                  {state === "BookingConfirmed" && "🚖 Booking confirmed"}

                  {state === "DriverAssigned" && "👨‍✈️ Driver assigned"}

                  {state === "DriverAccepted" && "👍 Driver accepted ride"}

                  {state === "RideStarted" && "🚗 Ride started"}

                  {state === "RideCompleted" && "🏁 Ride completed"}

                  {state === "RideCancelled" && "❌ Ride cancelled"}
                </div>
              </section>
            </>
          )}

          {offer &&
            (state === "OfferReceived" || state === "OfferSelected") && (
              <section className="content-section">
                <div className="info-card">
                  <h2>Available Offer</h2>

                  <p>
                    <strong>Driver:</strong> {offer.responseDriverName}
                  </p>

                  <p>
                    <strong>Vehicle:</strong> {offer.responseVehicleType}
                  </p>

                  <p>
                    <strong>ETA:</strong> {offer.responseEtaMinutes} min
                  </p>

                  <div style={{ marginTop: "20px" }}>
                    {state === "OfferReceived" && (
                      <button onClick={handleSelectOffer}>Select Offer</button>
                    )}

                    {state === "OfferSelected" && (
                      <button onClick={handleConfirmRide}>Confirm Ride</button>
                    )}
                  </div>
                </div>
              </section>
            )}
        </div>
      </div>
    </div>
  );
}

export default CustomerHomePage;
