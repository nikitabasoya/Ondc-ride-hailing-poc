{-# LANGUAGE DeriveGeneric #-}

module Domain.Status.StatusRequest where

import Data.Aeson
import GHC.Generics

data StatusRequest =
    StatusRequest
        { journeyId :: String
        , status :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON StatusRequest

instance ToJSON StatusRequest