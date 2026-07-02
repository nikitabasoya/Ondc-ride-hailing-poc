module App.AppEnv where

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

data AppEnv =
    AppEnv
        { appJourneyStore :: JourneyStore
        , appEventStore   :: EventStore
        , appEventBus     :: EventBus
        }