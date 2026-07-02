module Domain.Journey where

import State.JourneyState
import Domain.Offer

data Journey = Journey
    { journeyId :: String
    , pickupLocation :: String
    , destination :: String
    , currentState :: JourneyState
    , assignedDriverId :: Maybe String
    , selectedOffer :: Maybe Offer
    }
    deriving (Show)