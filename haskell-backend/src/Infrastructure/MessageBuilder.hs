{-# LANGUAGE OverloadedStrings #-}

module Infrastructure.MessageBuilder
    ( buildResponse
    ) where

import Data.Text (Text)

import Beckn.BecknResponse

import Infrastructure.ContextBuilder


buildResponse
    :: Text
    -> message
    -> IO (BecknResponse message)

buildResponse
    actionName
    responseMessage = do

    context <-
        buildContext
            actionName

    pure
        BecknResponse
            { context = context
            , message = responseMessage
            }