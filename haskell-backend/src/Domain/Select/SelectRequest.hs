{-# LANGUAGE DeriveGeneric #-}

module Domain.Select.SelectRequest where

import Data.Aeson
import GHC.Generics

data SelectRequest =
    SelectRequest
        { journeyId :: String
        , offerId :: String
        }
        deriving
            ( Show
            , Eq
            , Generic
            )

instance FromJSON SelectRequest

instance ToJSON SelectRequest