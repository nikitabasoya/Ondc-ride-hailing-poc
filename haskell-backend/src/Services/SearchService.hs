module Services.SearchService
    ( createNewJourney
    , attachOfferFromProvider
    ) where

import App.AppEnv
import App.Flow

import Control.Monad.Reader

import Domain.Journey
import Domain.JourneyFactory
import Domain.Offer

import Infrastructure.UUID

import Storage.JourneyStorage

import State.JourneyEvent
import State.JourneyStateEngine

import Services.EventService

import Clients.ProviderClient


createNewJourney
    :: String
    -> String
    -> Flow Journey

createNewJourney
    pickup
    destinationValue = do

    journeyStore <-
        asks appJourneyStore

    eventStore <-
        asks appEventStore

    eventBus <-
        asks appEventBus

    journeyKey <-
        liftIO generateJourneyId

    let newJourney =
            createJourney
                journeyKey
                pickup
                destinationValue

    liftIO $
        persistJourney
            journeyStore
            newJourney

    liftIO $
        recordEvent
            eventStore
            eventBus
            journeyKey
            JourneyCreatedEvent

    liftIO $
        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            SearchRequested

    ------------------------------------------------------------
    -- Notify Provider
    ------------------------------------------------------------

    liftIO $
        sendSearch
            journeyKey

    ------------------------------------------------------------

    maybeJourney <-
        liftIO $
            fetchJourney
                journeyStore
                journeyKey

    case maybeJourney of

        Just journey ->
            pure journey

        Nothing ->
            pure newJourney



attachOfferFromProvider
    :: String
    -> String
    -> String
    -> Int
    -> Flow ()

attachOfferFromProvider
    journeyKey
    driverNameValue
    vehicleTypeValue
    etaValue = do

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

            let providerOffer =
                    Offer
                        { offerId =
                            "provider-offer"

                        , driverName =
                            driverNameValue

                        , vehicleType =
                            vehicleTypeValue

                        , etaMinutes =
                            etaValue
                        }

            let updatedJourney =
                    journey
                        { selectedOffer =
                            Just providerOffer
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
                    OfferReceivedEvent