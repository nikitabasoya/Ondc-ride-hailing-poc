{-# LANGUAGE DeriveGeneric #-}

module Types.AcceptRideResponse where

import GHC.Generics
import Data.Aeson

data AcceptRideResponse =
    AcceptRideResponse
        { acceptedJourneyId :: String
        , acceptedDriverId :: String
        , acceptedState :: String
        }
        deriving (Show, Generic)

instance ToJSON AcceptRideResponse