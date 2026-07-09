{-# LANGUAGE DeriveGeneric #-}

module Clients.ProviderCancelRequest where

import GHC.Generics
import Data.Aeson

data ProviderCancelRequest =
    ProviderCancelRequest
        { journeyId :: String
        }
        deriving
            ( Show
            , Generic
            )

instance ToJSON ProviderCancelRequest
instance FromJSON ProviderCancelRequest