{-# LANGUAGE DeriveGeneric #-}

module Domain.Init.InitRequest where

import Data.Aeson
import GHC.Generics

data InitRequest =
    InitRequest
        { journeyId :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON InitRequest

instance ToJSON InitRequest