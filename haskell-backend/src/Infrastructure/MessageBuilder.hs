{-# LANGUAGE OverloadedStrings #-}

module Infrastructure.MessageBuilder
    ( buildResponse
    ) where

import Beckn.BecknResponse
import Beckn.BecknContext

import Infrastructure.ContextBuilder

import Data.Aeson (ToJSON)
import Data.Text (Text)


buildResponse
    :: ToJSON message
    => Text
    -> message
    -> IO (BecknResponse message)

buildResponse
    actionName
    responseMessage = do

    responseContext <-
        buildContext
            actionName

    pure $
        BecknResponse
            { context =
                responseContext

            , message =
                responseMessage
            }