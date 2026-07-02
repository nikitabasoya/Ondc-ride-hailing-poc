{-# LANGUAGE DeriveGeneric #-}

module Beckn.AckMessage where

import GHC.Generics
import Data.Aeson

import Beckn.Ack

data AckMessage =
    AckMessage
        { ack :: Ack
        }
    deriving
        ( Show
        , Generic
        )

instance ToJSON AckMessage
instance FromJSON AckMessage