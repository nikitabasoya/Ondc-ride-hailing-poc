{-# LANGUAGE DeriveGeneric #-}

module Domain.Confirm.ConfirmResponse where

import Data.Aeson
import GHC.Generics

data ConfirmResponse =
    ConfirmResponse
        { journeyId :: String
        , state :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON ConfirmResponse

instance ToJSON ConfirmResponse