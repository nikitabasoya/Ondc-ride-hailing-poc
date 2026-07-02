{-# LANGUAGE OverloadedStrings #-}

module Services.RustCancelClient where

import Network.HTTP.Simple

import Types.RustSearchRequest

sendCancelToProvider
    :: String
    -> IO ()

sendCancelToProvider journeyKey = do

    initialRequest <-
        parseRequest
            "POST http://localhost:9001/cancel"

    let request =
            setRequestBodyJSON
                (RustSearchRequest journeyKey)
                initialRequest

    _ <- httpNoBody request

    pure ()