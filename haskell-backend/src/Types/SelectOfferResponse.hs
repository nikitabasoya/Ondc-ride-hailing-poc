{-# LANGUAGE DeriveGeneric #-}

module Types.SelectOfferResponse where

import GHC.Generics
import Data.Aeson

data SelectOfferResponse =
    SelectOfferResponse
        { selectedJourneyId :: String
        , selectedState :: String
        }
        deriving (Show, Generic)

instance ToJSON SelectOfferResponse