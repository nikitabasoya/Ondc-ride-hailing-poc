{-# LANGUAGE OverloadedStrings #-}

module Api.SseApi where

import Web.Scotty

import Control.Monad.IO.Class
import Control.Concurrent.STM

import qualified Data.Text.Lazy as TL

import Store.EventBus
import Types.AppContext

registerSseRoutes
    :: AppContext
    -> ScottyM ()

registerSseRoutes appContext = do

    get "/events/:journeyId" $ do

        _journeyId <-
            pathParam "journeyId"
                :: ActionM String

        subscriber <-
            liftIO $
                subscribe
                    (eventBus appContext)

        message <-
            liftIO $
                atomically $
                    readTChan subscriber

        text $
            TL.pack message