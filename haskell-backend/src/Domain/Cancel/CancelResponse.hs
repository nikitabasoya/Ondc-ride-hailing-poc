{-# LANGUAGE DeriveGeneric #-}

module Domain.Cancel.CancelResponse where

import Data.Aeson
import GHC.Generics

data CancelResponse =
    CancelResponse
        { journeyId :: String
        , state :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON CancelResponse

instance ToJSON CancelResponse