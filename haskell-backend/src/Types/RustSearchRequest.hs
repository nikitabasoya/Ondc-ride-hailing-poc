{-# LANGUAGE DeriveGeneric #-}

module Types.RustSearchRequest where

import GHC.Generics
import Data.Aeson

data RustSearchRequest = RustSearchRequest
    { journeyId :: String
    }
    deriving (Show, Generic)

instance ToJSON RustSearchRequest