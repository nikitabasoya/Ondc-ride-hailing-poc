const JOURNEY_STEPS = [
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

const STEP_LABELS = {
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

function JourneyProgress({ events = [] }) {
  return (
    <div className="timeline-sidebar">
      <h2>Journey Progress</h2>

      {JOURNEY_STEPS.map((step, index) => {
        const completed = events.includes(step);

        const isCurrent =
          completed &&
          (index === JOURNEY_STEPS.length - 1 ||
            !events.includes(JOURNEY_STEPS[index + 1]));

        return (
          <div key={step}>
            <div className="timeline-step">
              <div
                className={`timeline-dot ${
                  completed ? (isCurrent ? "active" : "completed") : "pending"
                }`}
              />

              <span>{STEP_LABELS[step]}</span>
            </div>

            {index < JOURNEY_STEPS.length - 1 && (
              <div className="timeline-line" />
            )}
          </div>
        );
      })}
    </div>
  );
}

export default JourneyProgress;
