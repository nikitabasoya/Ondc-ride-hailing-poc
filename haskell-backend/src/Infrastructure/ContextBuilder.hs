{-# LANGUAGE OverloadedStrings #-}

module Infrastructure.ContextBuilder
    ( buildContext
    ) where

import Beckn.BecknContext

import Data.Text (Text)
import qualified Data.Text as T

import Data.Time

import Data.UUID
import Data.UUID.V4

buildContext
    :: Text
    -> IO BecknContext

buildContext actionName = do

    transactionUuid <-
        nextRandom

    messageUuid <-
        nextRandom

    currentTime <-
        getCurrentTime

    pure
        BecknContext
            { domain =
                "ONDC:TRV10"

            , action =
                actionName

            , country =
                "IND"

            , city =
                "std:080"

            , coreVersion =
                "1.2.0"

            , bapId =
                "localhost"

            , bapUri =
                "http://localhost:8080"

            , bppId =
                Nothing

            , bppUri =
                Nothing

            , transactionId =
                T.pack
                    (toString transactionUuid)

            , messageId =
                T.pack
                    (toString messageUuid)

            , timestamp =
                T.pack
                    (show currentTime)

            , ttl =
                "PT30S"
            }