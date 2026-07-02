{-# LANGUAGE DeriveGeneric #-}

module Types.RegisterDriverRequest where

import GHC.Generics
import Data.Aeson

data RegisterDriverRequest =
    RegisterDriverRequest
        { requestDriverName :: String
        , requestVehicleNumber :: String
        , requestVehicleType :: String
        }
        deriving (Show, Generic)

instance FromJSON RegisterDriverRequest