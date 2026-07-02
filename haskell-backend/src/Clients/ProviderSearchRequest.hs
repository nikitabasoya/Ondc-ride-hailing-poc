{-# LANGUAGE DeriveGeneric #-}

module Clients.ProviderSearchRequest where

import GHC.Generics
import Data.Aeson

data ProviderSearchRequest =
    ProviderSearchRequest
        { journeyId :: String
        }
        deriving
            ( Show
            , Generic
            )

instance ToJSON ProviderSearchRequest
instance FromJSON ProviderSearchRequest