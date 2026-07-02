{-# LANGUAGE DeriveGeneric #-}

module Types.OnStatusRequest where

import GHC.Generics
import Data.Aeson

data OnStatusRequest =
    OnStatusRequest
        { journeyId :: String
        , status    :: String
        }
    deriving (Show, Generic)

instance FromJSON OnStatusRequest