{-# LANGUAGE DeriveGeneric #-}

module Types.OfferResponse where

import GHC.Generics
import Data.Aeson

data OfferResponse =
    OfferResponse
        { responseOfferId :: String
        , responseDriverName :: String
        , responseVehicleType :: String
        , responseEtaMinutes :: Int
        }
        deriving (Show, Generic)

instance ToJSON OfferResponse