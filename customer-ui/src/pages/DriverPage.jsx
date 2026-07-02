import { useEffect, useState } from "react";
import {
  getDrivers,
  getRideRequests,
  acceptRideRequest,
  startRide,
  completeRide,
  cancelRide,
} from "../services/driverApi";

function DriverPage() {
  const [drivers, setDrivers] = useState([]);
  const [rideRequests, setRideRequests] = useState([]);
  const [activeJourneyId, setActiveJourneyId] = useState(null);
  const [rideState, setRideState] = useState("Waiting");

  useEffect(() => {
    document.title = "Driver Portal";

    loadData();

    const interval = setInterval(() => {
      loadData();
    }, 2000);

    return () => clearInterval(interval);
  }, []);

  const loadData = async () => {
    const driverData = await getDrivers();
    setDrivers(driverData);

    const requestData = await getRideRequests();
    setRideRequests(requestData);
  };

  const handleAcceptRide = async (requestId, journeyId, driverId) => {
    await acceptRideRequest(requestId, driverId);

    setActiveJourneyId(journeyId);
    setRideState("Accepted");
    setRideRequests([]);

    loadData();
  };

  return (
    <div className="dashboard">
      <header className="topbar">
        <h2>Driver Portal 🚖</h2>

        <div className="profile">Driver 👨‍✈️</div>
      </header>

      <section className="hero">
        <div className="hero-card">
          <h1>Welcome Driver</h1>

          <p>Manage ride requests and active rides</p>
        </div>
      </section>

      <section className="content-section">
        <h2>Driver Details</h2>

        {drivers.length === 0 ? (
          <div className="info-card">No Driver Registered</div>
        ) : (
          <div className="info-card">
            <p>
              <strong>Name:</strong> {drivers[0].driver_name}
            </p>

            <p>
              <strong>Vehicle:</strong> {drivers[0].vehicle_type}
            </p>

            <p>
              <strong>Status:</strong> {drivers[0].status}
            </p>
          </div>
        )}
      </section>

      {!activeJourneyId && (
        <section className="content-section">
          <h2>Incoming Ride Requests</h2>

          {rideRequests.length === 0 ? (
            <div className="info-card">No pending requests</div>
          ) : (
            rideRequests.map((request) => (
              <div className="info-card" key={request.request_id}>
                <p>
                  <strong>Journey:</strong> {request.journey_id}
                </p>

                <button
                  onClick={() =>
                    drivers.length > 0 &&
                    handleAcceptRide(
                      request.request_id,
                      request.journey_id,
                      drivers[0].driver_id,
                    )
                  }
                >
                  Accept Ride
                </button>
              </div>
            ))
          )}
        </section>
      )}

      {activeJourneyId && (
        <section className="content-section">
          <h2>Active Ride</h2>

          <div className="info-card">
            <p>
              <strong>Journey ID:</strong> {activeJourneyId}
            </p>

            <p>
              <strong>Ride Status:</strong>{" "}
              {rideState === "Accepted" && "🟡 Accepted"}
              {rideState === "Started" && "🟢 Ride In Progress"}
              {rideState === "Completed" && "✅ Completed"}
              {rideState === "Cancelled" && "❌ Cancelled"}
              {rideState === "Waiting" && "⏳ Waiting"}
            </p>

            {rideState === "Accepted" && (
              <button
                onClick={async () => {
                  await startRide(activeJourneyId);

                  setRideState("Started");
                }}
              >
                Start Ride
              </button>
            )}

            {rideState === "Started" && (
              <button
                onClick={async () => {
                  await completeRide(activeJourneyId);

                  setRideState("Completed");

                  setTimeout(() => {
                    setActiveJourneyId(null);

                    setRideState("Waiting");
                  }, 3000);
                }}
              >
                Complete Ride
              </button>
            )}

            {rideState === "Accepted" && (
              <button
                style={{
                  marginLeft: "10px",
                }}
                onClick={async () => {
                  await cancelRide(activeJourneyId);

                  setRideState("Cancelled");

                  setTimeout(() => {
                    setActiveJourneyId(null);

                    setRideState("Waiting");
                  }, 3000);
                }}
              >
                Cancel Ride
              </button>
            )}

            {rideState === "Completed" && (
              <h3>✅ Ride Completed Successfully</h3>
            )}

            {rideState === "Cancelled" && <h3>❌ Ride Cancelled</h3>}
          </div>
        </section>
      )}
    </div>
  );
}

export default DriverPage;
