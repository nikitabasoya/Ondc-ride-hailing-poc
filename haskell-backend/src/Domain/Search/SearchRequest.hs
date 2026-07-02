{-# LANGUAGE DeriveGeneric #-}

module Domain.Search.SearchRequest where

import Data.Aeson
import GHC.Generics

data SearchRequest =
    SearchRequest
        { pickupLocation :: String
        , destinationLocation :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON SearchRequest

instance ToJSON SearchRequest