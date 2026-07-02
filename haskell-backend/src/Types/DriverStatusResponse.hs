{-# LANGUAGE DeriveGeneric #-}

module Types.DriverStatusResponse where

import GHC.Generics
import Data.Aeson

data DriverStatusResponse =
    DriverStatusResponse
        { driverIdResponse :: String
        , statusResponse :: String
        }
        deriving (Show, Generic)

instance ToJSON DriverStatusResponse