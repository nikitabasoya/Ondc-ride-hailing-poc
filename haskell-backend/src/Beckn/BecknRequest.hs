{-# LANGUAGE DeriveGeneric #-}

module Beckn.BecknRequest where

import GHC.Generics
import Data.Aeson

import Beckn.BecknContext

data BecknRequest message =
    BecknRequest
        { context :: BecknContext
        , message :: message
        }
    deriving (Show, Generic)

instance (ToJSON message) => ToJSON (BecknRequest message)
instance (FromJSON message) => FromJSON (BecknRequest message)