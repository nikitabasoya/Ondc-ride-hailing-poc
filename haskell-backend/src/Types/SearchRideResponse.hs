{-# LANGUAGE DeriveGeneric #-}

module Types.SearchRideResponse where

import GHC.Generics
import Data.Aeson

data SearchRideResponse =
    SearchRideResponse
        { journeyId :: String
        , state :: String
        }
        deriving (Show, Generic)

instance ToJSON SearchRideResponse