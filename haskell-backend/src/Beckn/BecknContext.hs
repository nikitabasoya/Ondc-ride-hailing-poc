{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}

module Beckn.BecknContext where

import GHC.Generics
import Data.Aeson
import Data.Text (Text)

data BecknContext =
    BecknContext
        { domain :: Text
        , action :: Text
        , country :: Text
        , city :: Text
        , coreVersion :: Text
        , bapId :: Text
        , bapUri :: Text
        , bppId :: Maybe Text
        , bppUri :: Maybe Text
        , transactionId :: Text
        , messageId :: Text
        , timestamp :: Text
        , ttl :: Text
        }
    deriving (Show, Generic)

instance ToJSON BecknContext
instance FromJSON BecknContext