{-# LANGUAGE DeriveGeneric #-}

module Domain.Cancel.CancelRequest where

import Data.Aeson
import GHC.Generics

data CancelRequest =
    CancelRequest
        { journeyId :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON CancelRequest

instance ToJSON CancelRequest