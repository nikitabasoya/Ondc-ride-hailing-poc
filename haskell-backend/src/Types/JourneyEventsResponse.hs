{-# LANGUAGE DeriveGeneric #-}

module Types.JourneyEventsResponse where

import GHC.Generics
import Data.Aeson

data JourneyEventsResponse =
    JourneyEventsResponse
        { events :: [String]
        }
        deriving (Show, Generic)

instance ToJSON JourneyEventsResponse