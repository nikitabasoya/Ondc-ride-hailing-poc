{-# LANGUAGE DeriveGeneric #-}

module Types.ConfirmRideResponse where

import GHC.Generics
import Data.Aeson

data ConfirmRideResponse =
    ConfirmRideResponse
        { confirmedJourneyId :: String
        , confirmedState :: String
        }
        deriving (Show, Generic)

instance ToJSON ConfirmRideResponse