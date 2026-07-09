function OfferCard({ offer, state, onSelectOffer, onConfirmRide }) {
  if (!offer) return null;

  return (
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
            <button onClick={onSelectOffer}>Select Offer</button>
          )}

          {state === "OfferSelected" && (
            <button onClick={onConfirmRide}>Confirm Ride</button>
          )}
        </div>
      </div>
    </section>
  );
}

export default OfferCard;
