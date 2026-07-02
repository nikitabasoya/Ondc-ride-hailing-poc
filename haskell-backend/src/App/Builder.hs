module App.Builder
    ( buildAppEnv
    ) where

import App.AppEnv

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

buildAppEnv :: IO AppEnv
buildAppEnv = do

    journeyStore <- newJourneyStore

    eventStore <- newEventStore

    eventBus <- newEventBus

    pure
        AppEnv
            { appJourneyStore = journeyStore
            , appEventStore = eventStore
            , appEventBus = eventBus
            }