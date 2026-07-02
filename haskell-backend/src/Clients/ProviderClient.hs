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

import Clients.ProviderSearchRequest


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
                ProviderSearchRequest
                    { journeyId =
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

sendSelect journeyKey =
    putStrLn $
        "TODO : send SELECT -> "
            ++ journeyKey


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

sendConfirm journeyKey =
    putStrLn $
        "TODO : send CONFIRM -> "
            ++ journeyKey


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

sendCancel journeyKey =
    putStrLn $
        "TODO : send CANCEL -> "
            ++ journeyKey