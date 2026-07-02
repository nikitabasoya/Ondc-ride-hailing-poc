{-# LANGUAGE OverloadedStrings #-}

module Services.RustProviderClient where

import Network.HTTP.Simple
import Control.Exception

import Types.RustSearchRequest

sendSearchToProvider
    :: String
    -> IO ()

sendSearchToProvider journeyKey = do

    putStrLn $
        "Calling Rust for journey: "
        ++ journeyKey

    result <-
        try $ do

            initialRequest <-
                parseRequest
                    "POST http://localhost:9001/search"

            let request =
                    setRequestBodyJSON
                        (RustSearchRequest journeyKey)
                        initialRequest

            _ <- httpNoBody request
            pure ()

        :: IO (Either SomeException ())

    print result

    pure ()