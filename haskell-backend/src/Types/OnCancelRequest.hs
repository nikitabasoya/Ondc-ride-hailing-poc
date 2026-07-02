{-# LANGUAGE DeriveGeneric #-}

module Types.OnCancelRequest where

import GHC.Generics
import Data.Aeson

data OnCancelRequest =
    OnCancelRequest
        { journeyId :: String
        }
    deriving (Show, Generic)

instance FromJSON OnCancelRequest