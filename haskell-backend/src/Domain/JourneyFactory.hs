module Domain.JourneyFactory
    ( createJourney
    ) where

import Domain.Journey

import State.JourneyState

createJourney
    :: String
    -> String
    -> String
    -> Journey

createJourney
    journeyKey
    pickup
    destinationValue =

    Journey
        { journeyId =
            journeyKey

        , pickupLocation =
            pickup

        , destination =
            destinationValue

        , currentState =
            JourneyCreated

        , assignedDriverId =
            Nothing

        , selectedOffer =
            Nothing
        }