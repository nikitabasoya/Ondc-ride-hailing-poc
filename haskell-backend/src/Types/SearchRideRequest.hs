{-# LANGUAGE DeriveGeneric #-}

module Types.SearchRideRequest where

import GHC.Generics
import Data.Aeson

data SearchRideRequest =
    SearchRideRequest
        { pickupLocation :: String
        , destination :: String
        }
        deriving (Show, Generic)

instance FromJSON SearchRideRequest