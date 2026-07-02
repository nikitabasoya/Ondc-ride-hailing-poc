{-# LANGUAGE OverloadedStrings #-}

module Clients.ProviderClient
    ( searchProvider
    ) where

import Network.HTTP.Simple
import Data.Aeson

import qualified Data.ByteString.Lazy.Char8 as LBS

searchProvider
    :: Value
    -> IO ()

searchProvider requestBody = do

    request <-
        parseRequest
            "POST http://localhost:9001/search"

    let httpRequest =
            setRequestMethod "POST"
            $ setRequestBodyJSON requestBody
            $ request

    _ <-
        httpNoBody httpRequest

    pure ()