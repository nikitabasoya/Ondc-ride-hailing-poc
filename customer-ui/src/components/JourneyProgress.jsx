function JourneyProgress({ events }) {
  const steps = [
    "JourneyCreatedEvent",
    "SearchRequested",
    "OfferReceivedEvent",
    "OfferSelectedEvent",
    "BookingConfirmedEvent",
    "DriverAssignedEvent",
    "DriverAcceptedEvent",
    "RideStartedEvent",
    "RideCompletedEvent",
  ];

  const labels = {
    JourneyCreatedEvent: "Journey Created",
    SearchRequested: "Searching Drivers",
    OfferReceivedEvent: "Offer Received",
    OfferSelectedEvent: "Offer Selected",
    BookingConfirmedEvent: "Booking Confirmed",
    DriverAssignedEvent: "Driver Assigned",
    DriverAcceptedEvent: "Driver Accepted",
    RideStartedEvent: "Ride Started",
    RideCompletedEvent: "Ride Completed",
  };

  return (
    <div className="timeline-sidebar">
      <h2>Journey Progress</h2>

      {steps.map((step, index) => {
        const completed = events.includes(step);

        const nextStep =
          index < steps.length - 1 && !events.includes(steps[index + 1]);

        return (
          <div key={step}>
            <div className="timeline-step">
              <div
                className={`timeline-dot ${
                  completed ? (nextStep ? "active" : "completed") : "pending"
                }`}
              />

              <span>{labels[step]}</span>
            </div>

            {index < steps.length - 1 && <div className="timeline-line" />}
          </div>
        );
      })}
    </div>
  );
}

export default JourneyProgress;
