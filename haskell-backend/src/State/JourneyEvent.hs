module State.JourneyEvent where

data JourneyEvent
    = JourneyCreatedEvent
    | SearchRequested
    | OfferReceivedEvent
    | OfferSelectedEvent
    | BookingConfirmedEvent
    | DriverAssignedEvent
    | DriverAcceptedEvent
    | RideStartedEvent
    | RideCompletedEvent
    | RideCancelledEvent
    deriving (Show, Eq)