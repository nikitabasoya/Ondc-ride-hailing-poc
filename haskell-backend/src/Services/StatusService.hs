module Services.StatusService
    ( acceptRide
    , startRide
    , completeRide
    ) where

import App.AppEnv
import App.Flow

import Control.Monad.Reader
import Control.Monad.IO.Class

import State.JourneyEvent
import State.JourneyStateEngine

acceptRide
    :: String
    -> Flow ()

acceptRide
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
            DriverAcceptedEvent


startRide
    :: String
    -> Flow ()

startRide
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
            RideStartedEvent


completeRide
    :: String
    -> Flow ()

completeRide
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
            RideCompletedEvent