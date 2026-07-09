module Services.SelectService
    ( selectOffer
    ) where

import App.AppEnv
import App.Flow

import Control.Monad.Reader

import State.JourneyEvent
import State.JourneyStateEngine

import Clients.ProviderClient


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

    ------------------------------------------------------------
    -- Notify Provider
    ------------------------------------------------------------

    liftIO $
        sendSelect
            journeyKey