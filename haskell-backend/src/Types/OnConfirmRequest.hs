{-# LANGUAGE DeriveGeneric #-}

module Types.OnConfirmRequest where

import GHC.Generics
import Data.Aeson

data OnConfirmRequest = OnConfirmRequest
    { journeyId :: String
    , driverId  :: String
    }
    deriving (Show, Generic)

instance FromJSON OnConfirmRequest