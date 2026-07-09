module Services.ConfirmService
    ( confirmJourney
    , assignDriver
    ) where

import App.AppEnv
import App.Flow

import Control.Monad.Reader
import Control.Monad.IO.Class

import Domain.Journey

import Storage.JourneyStorage

import State.JourneyEvent
import State.JourneyStateEngine

import Clients.ProviderClient


confirmJourney
    :: String
    -> Flow ()

confirmJourney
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
            BookingConfirmedEvent

    ------------------------------------------------------------
    -- Notify Provider
    ------------------------------------------------------------

    liftIO $
        sendConfirm
            journeyKey


assignDriver
    :: String
    -> String
    -> Flow ()

assignDriver
    journeyKey
    driverKey = do

    journeyStore <-
        asks appJourneyStore

    eventStore <-
        asks appEventStore

    eventBus <-
        asks appEventBus

    maybeJourney <-
        liftIO $
            fetchJourney
                journeyStore
                journeyKey

    case maybeJourney of

        Nothing ->
            pure ()

        Just journey -> do

            let updatedJourney =
                    journey
                        { assignedDriverId =
                            Just driverKey
                        }

            liftIO $
                updateJourney
                    journeyStore
                    updatedJourney

            liftIO $
                applyEvent
                    journeyStore
                    eventStore
                    eventBus
                    journeyKey
                    DriverAssignedEvent