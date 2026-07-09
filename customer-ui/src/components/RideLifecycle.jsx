function RideLifecycle({ state }) {
  if (!state) return null;

  const lifecycleMessages = {
    Searching: "🔍 Searching nearby drivers...",
    OfferReceived: "💰 Offer received from provider",
    OfferSelected: "✅ Offer selected",
    BookingConfirmed: "🚖 Booking confirmed",
    DriverAssigned: "👨‍✈️ Driver assigned",
    DriverAccepted: "👍 Driver accepted ride",
    RideStarted: "🚗 Ride started",
    RideCompleted: "🏁 Ride completed",
    RideCancelled: "❌ Ride cancelled",
  };

  return (
    <section className="content-section">
      <h2>Ride Lifecycle</h2>

      <div className="status-banner">{lifecycleMessages[state] || state}</div>
    </section>
  );
}

export default RideLifecycle;
