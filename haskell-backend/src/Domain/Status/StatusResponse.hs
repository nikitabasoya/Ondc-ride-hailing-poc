{-# LANGUAGE DeriveGeneric #-}

module Domain.Status.StatusResponse where

import Data.Aeson
import GHC.Generics

data StatusResponse =
    StatusResponse
        { journeyId :: String
        , status :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON StatusResponse

instance ToJSON StatusResponse