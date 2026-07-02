{-# LANGUAGE DeriveGeneric #-}

module Types.RideRequestResponse where

import GHC.Generics
import Data.Aeson

data RideRequestResponse =
    RideRequestResponse
        { responseRequestId :: String
        , responseJourneyId :: String
        , responsePickupLocation :: String
        , responseDestination :: String
        }
        deriving (Show, Generic)

instance ToJSON RideRequestResponse