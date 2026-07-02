{-# LANGUAGE DeriveGeneric #-}

module Domain.Search.SearchResponse where

import Data.Aeson
import GHC.Generics

data SearchResponse =
    SearchResponse
        { journeyId :: String
        , transactionId :: String
        , messageId :: String
        , state :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON SearchResponse

instance ToJSON SearchResponse