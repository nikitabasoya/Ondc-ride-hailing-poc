{-# LANGUAGE DeriveGeneric #-}

module Domain.Confirm.ConfirmRequest where

import Data.Aeson
import GHC.Generics

data ConfirmRequest =
    ConfirmRequest
        { journeyId :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON ConfirmRequest

instance ToJSON ConfirmRequest