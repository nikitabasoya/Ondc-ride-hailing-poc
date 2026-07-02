{-# LANGUAGE DeriveGeneric #-}

module Beckn.Ack where

import GHC.Generics
import Data.Aeson
import Data.Text (Text)

data Ack =
    Ack
        { status :: Text
        }
    deriving
        ( Show
        , Generic
        )

instance ToJSON Ack
instance FromJSON Ack