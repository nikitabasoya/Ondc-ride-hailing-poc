{-# LANGUAGE DeriveGeneric #-}

module Types.OnSearchRequest where

import GHC.Generics
import Data.Aeson

data OnSearchRequest =
    OnSearchRequest
        { journeyId :: String
        , driverId :: String
        , driverName :: String
        , vehicleType :: String
        , etaMinutes :: Int
        }
        deriving (Show, Generic)

instance FromJSON OnSearchRequest