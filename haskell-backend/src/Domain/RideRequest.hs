module Domain.RideRequest where

data RideRequest =
    RideRequest
        { requestId :: String
        , requestJourneyId :: String
        , pickupLocation :: String
        , destination :: String
        , assignedDriverId :: Maybe String
        }
        deriving (Show)