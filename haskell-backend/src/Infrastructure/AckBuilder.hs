{-# LANGUAGE OverloadedStrings #-}

module Infrastructure.AckBuilder
    ( buildAckResponse
    ) where

import Beckn.Ack
import Beckn.AckMessage
import Beckn.BecknResponse

import Infrastructure.ContextBuilder

import Data.Text (Text)


buildAckResponse
    :: Text
    -> IO (BecknResponse AckMessage)

buildAckResponse actionName = do

    responseContext <-
        buildContext
            actionName

    pure $
        BecknResponse
            { context =
                responseContext

            , message =
                AckMessage
                    { ack =
                        Ack
                            { status =
                                "ACK"
                            }
                    }
            }