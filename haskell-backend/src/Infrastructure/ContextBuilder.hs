{-# LANGUAGE OverloadedStrings #-}

module Infrastructure.ContextBuilder
    ( buildContext
    , copyContext
    ) where

import Beckn.BecknContext

import Data.Text (Text)
import qualified Data.Text as T

import Data.Time

import Data.UUID
import Data.UUID.V4


------------------------------------------------------------
-- Create a brand new Beckn Context
------------------------------------------------------------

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


------------------------------------------------------------
-- Copy an existing Beckn Context
------------------------------------------------------------

copyContext
    :: BecknContext
    -> Text
    -> IO BecknContext

copyContext oldContext actionName = do

    messageUuid <-
        nextRandom

    currentTime <-
        getCurrentTime

    pure
        oldContext
            { action =
                actionName

            , messageId =
                T.pack
                    (toString messageUuid)

            , timestamp =
                T.pack
                    (show currentTime)
            }