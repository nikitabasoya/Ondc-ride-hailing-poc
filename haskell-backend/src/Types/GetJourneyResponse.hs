{-# LANGUAGE DeriveGeneric #-}

module Types.GetJourneyResponse where

import GHC.Generics
import Data.Aeson

data GetJourneyResponse =
    GetJourneyResponse
        { responseJourneyId :: String
        , responsePickupLocation :: String
        , responseDestination :: String
        , responseState :: String
        }
        deriving (Show, Generic)

instance ToJSON GetJourneyResponse