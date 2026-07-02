module State.StateTransitionService where

import State.JourneyState
import State.JourneyEvent

transition
    :: JourneyState
    -> JourneyEvent
    -> Maybe JourneyState

transition JourneyCreated SearchRequested =
    Just Searching

transition Searching OfferReceivedEvent =
    Just OfferReceived

transition OfferReceived OfferSelectedEvent =
    Just OfferSelected

transition OfferSelected BookingConfirmedEvent =
    Just BookingConfirmed

transition BookingConfirmed DriverAssignedEvent =
    Just DriverAssigned

transition DriverAssigned DriverAcceptedEvent =
    Just DriverAccepted

transition DriverAccepted RideStartedEvent =
    Just RideStarted

transition RideStarted RideCompletedEvent =
    Just RideCompleted

transition Searching RideCancelledEvent =
    Just RideCancelled

transition OfferReceived RideCancelledEvent =
    Just RideCancelled

transition OfferSelected RideCancelledEvent =
    Just RideCancelled

transition BookingConfirmed RideCancelledEvent =
    Just RideCancelled

transition DriverAssigned RideCancelledEvent =
    Just RideCancelled

transition DriverAccepted RideCancelledEvent =
    Just RideCancelled

transition RideStarted RideCancelledEvent =
    Just RideCancelled

transition _ _ =
    Nothing