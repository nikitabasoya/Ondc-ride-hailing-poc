{-# LANGUAGE DeriveGeneric #-}

module Domain.Select.SelectResponse where

import Data.Aeson
import GHC.Generics

data SelectResponse =
    SelectResponse
        { journeyId :: String
        , state :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON SelectResponse

instance ToJSON SelectResponse