module Services.SelectService
    ( selectOffer
    ) where

import App.AppEnv
import App.Flow

import Control.Monad.Reader
import Control.Monad.IO.Class

import State.JourneyEvent
import State.JourneyStateEngine

selectOffer
    :: String
    -> Flow ()

selectOffer
    journeyKey = do

    journeyStore <-
        asks appJourneyStore

    eventStore <-
        asks appEventStore

    eventBus <-
        asks appEventBus

    liftIO $
        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            OfferSelectedEvent