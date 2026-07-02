{-# LANGUAGE DeriveGeneric #-}

module Beckn.AckResponse where

import GHC.Generics
import Data.Aeson

import Beckn.Ack


data AckResponse =
    AckResponse
        { ack :: Ack
        }
        deriving
            ( Show
            , Generic
            )

instance ToJSON AckResponse

instance FromJSON AckResponse