{-# LANGUAGE OverloadedStrings #-}

module Services.RustConfirmClient where

import Network.HTTP.Simple

import Types.RustSearchRequest

sendConfirmToProvider
    :: String
    -> IO ()

sendConfirmToProvider journeyKey = do

    initialRequest <-
        parseRequest
            "POST http://localhost:9001/confirm"

    let request =
            setRequestBodyJSON
                (RustSearchRequest journeyKey)
                initialRequest

    _ <- httpNoBody request

    pure ()