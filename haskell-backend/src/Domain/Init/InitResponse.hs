{-# LANGUAGE DeriveGeneric #-}

module Domain.Init.InitResponse where

import Data.Aeson
import GHC.Generics

data InitResponse =
    InitResponse
        { journeyId :: String
        , state :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON InitResponse

instance ToJSON InitResponse