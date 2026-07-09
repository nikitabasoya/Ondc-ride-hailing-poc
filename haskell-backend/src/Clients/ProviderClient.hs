{-# LANGUAGE OverloadedStrings #-}

module Clients.ProviderClient
    ( sendSearch
    , sendSelect
    , sendInit
    , sendConfirm
    , sendStatus
    , sendCancel
    ) where

import Network.HTTP.Simple

import qualified Clients.ProviderSearchRequest as ProviderSearchRequest
import qualified Clients.ProviderSelectRequest as ProviderSelectRequest
import qualified Clients.ProviderConfirmRequest as ProviderConfirmRequest
import qualified Clients.ProviderCancelRequest as ProviderCancelRequest

------------------------------------------------------------
-- Search
------------------------------------------------------------

sendSearch
    :: String
    -> IO ()

sendSearch journeyKey = do

    initialRequest <-
        parseRequest
            "POST http://localhost:9001/search"

    let request =
            setRequestMethod
                "POST"
            $
            setRequestHeader
                "Content-Type"
                ["application/json"]
            $
            setRequestBodyJSON
                ProviderSearchRequest.ProviderSearchRequest
                    { ProviderSearchRequest.journeyId =
                        journeyKey
                    }
            $
            initialRequest

    response <-
        httpNoBody
            request

    print $
        getResponseStatusCode
            response


------------------------------------------------------------
-- Select
------------------------------------------------------------

sendSelect
    :: String
    -> IO ()

sendSelect journeyKey = do

    initialRequest <-
        parseRequest
            "POST http://localhost:9001/select"

    let request =
            setRequestMethod
                "POST"
            $
            setRequestHeader
                "Content-Type"
                ["application/json"]
            $
            setRequestBodyJSON
                ProviderSelectRequest.ProviderSelectRequest
                    { ProviderSelectRequest.journeyId =
                        journeyKey
                    }
            $
            initialRequest

    response <-
        httpNoBody
            request

    print $
        getResponseStatusCode
            response


------------------------------------------------------------
-- Init
------------------------------------------------------------

sendInit
    :: String
    -> IO ()

sendInit journeyKey =
    putStrLn $
        "TODO : send INIT -> "
            ++ journeyKey


------------------------------------------------------------
-- Confirm
------------------------------------------------------------

sendConfirm
    :: String
    -> IO ()

sendConfirm journeyKey = do

    initialRequest <-
        parseRequest
            "POST http://localhost:9001/confirm"

    let request =
            setRequestMethod
                "POST"
            $
            setRequestHeader
                "Content-Type"
                ["application/json"]
            $
            setRequestBodyJSON
                ProviderConfirmRequest.ProviderConfirmRequest
                    { ProviderConfirmRequest.journeyId =
                        journeyKey
                    }
            $
            initialRequest

    response <-
        httpNoBody
            request

    print $
        getResponseStatusCode
            response


------------------------------------------------------------
-- Status
------------------------------------------------------------

sendStatus
    :: String
    -> IO ()

sendStatus journeyKey =
    putStrLn $
        "TODO : send STATUS -> "
            ++ journeyKey


------------------------------------------------------------
-- Cancel
------------------------------------------------------------

sendCancel
    :: String
    -> IO ()

sendCancel journeyKey = do

    initialRequest <-
        parseRequest
            "POST http://localhost:9001/cancel"

    let request =
            setRequestMethod
                "POST"
            $
            setRequestHeader
                "Content-Type"
                ["application/json"]
            $
            setRequestBodyJSON
                ProviderCancelRequest.ProviderCancelRequest
                    { ProviderCancelRequest.journeyId =
                        journeyKey
                    }
            $
            initialRequest

    response <-
        httpNoBody
            request

    print $
        getResponseStatusCode
            response