{-# LANGUAGE DeriveGeneric #-}

module Beckn.BecknResponse where

import GHC.Generics
import Data.Aeson

import Beckn.BecknContext

data BecknResponse message =
    BecknResponse
        { context :: BecknContext
        , message :: message
        }
    deriving (Show, Generic)

instance (ToJSON message) => ToJSON (BecknResponse message)
instance (FromJSON message) => FromJSON (BecknResponse message)