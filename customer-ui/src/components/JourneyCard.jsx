function JourneyCard({ journey, offer }) {
  if (!journey) return null;

  return (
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
          <strong>Vehicle:</strong> {offer?.responseVehicleType || "-"}
        </p>

        <p>
          <strong>ETA:</strong>{" "}
          {offer?.responseEtaMinutes ? `${offer.responseEtaMinutes} min` : "-"}
        </p>
      </div>
    </section>
  );
}

export default JourneyCard;
