{-# LANGUAGE OverloadedStrings #-}

module Api.SseApi
    ( registerSseRoutes
    ) where

import Web.Scotty

import App.AppEnv

import Store.EventBus

import Control.Concurrent.STM

import qualified Data.Text.Lazy as TL


registerSseRoutes
    :: AppEnv
    -> ScottyM ()

registerSseRoutes appEnv = do

    get "/events/stream" $ do

        subscriber <-
            liftIO $
                subscribe
                    (appEventBus appEnv)

        eventMessage <-
            liftIO $
                atomically $
                    readTChan subscriber

        text $
            TL.pack eventMessage