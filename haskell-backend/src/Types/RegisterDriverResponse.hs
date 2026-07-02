{-# LANGUAGE DeriveGeneric #-}

module Types.RegisterDriverResponse where

import GHC.Generics
import Data.Aeson

data RegisterDriverResponse =
    RegisterDriverResponse
        { responseDriverId :: String
        , responseStatus :: String
        }
        deriving (Show, Generic)

instance ToJSON RegisterDriverResponse