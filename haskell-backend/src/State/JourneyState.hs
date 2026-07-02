module State.JourneyState where

data JourneyState
    = JourneyCreated
    | Searching
    | OfferReceived
    | OfferSelected
    | BookingConfirmed
    | DriverAssigned
    | DriverAccepted
    | RideStarted
    | RideCompleted
    | RideCancelled
    deriving (Show, Eq)