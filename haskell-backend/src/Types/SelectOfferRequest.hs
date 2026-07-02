{-# LANGUAGE DeriveGeneric #-}

module Types.SelectOfferRequest where

import GHC.Generics
import Data.Aeson

data SelectOfferRequest =
    SelectOfferRequest
        { offerId :: String
        }
        deriving (Show, Generic)

instance FromJSON SelectOfferRequest