{-# LANGUAGE DeriveGeneric #-}

module Clients.ProviderConfirmRequest where

import GHC.Generics
import Data.Aeson

data ProviderConfirmRequest =
    ProviderConfirmRequest
        { journeyId :: String
        }
        deriving
            ( Show
            , Generic
            )

instance ToJSON ProviderConfirmRequest
instance FromJSON ProviderConfirmRequest