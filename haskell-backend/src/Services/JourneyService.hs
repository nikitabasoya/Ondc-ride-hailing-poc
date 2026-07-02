module Services.JourneyService where

import Domain.Journey
import Domain.Offer

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

import State.JourneyState
import State.JourneyEvent
import State.StateTransitionService

import Services.EventService

import Data.UUID.V4
import Data.UUID

createJourney
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> Journey
    -> IO ()

createJourney journeyStore eventStore eventBus journey = do

    saveJourney journeyStore journey

    recordEvent
        eventStore
        eventBus
        (journeyId journey)
        JourneyCreatedEvent


findJourney
    :: JourneyStore
    -> String
    -> IO (Maybe Journey)

findJourney =
    getJourney


applyEvent
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> JourneyEvent
    -> IO ()

applyEvent journeyStore eventStore eventBus journeyKey event = do

    maybeJourney <-
        getJourney
            journeyStore
            journeyKey

    case maybeJourney of

        Nothing ->
            pure ()

        Just journey ->

            case transition
                    (currentState journey)
                    event of

                Nothing ->
                    pure ()

                Just newState -> do

                    let updatedJourney =
                            journey
                                { currentState =
                                    newState
                                }

                    saveJourney
                        journeyStore
                        updatedJourney

                    recordEvent
                        eventStore
                        eventBus
                        journeyKey
                        event


createNewJourney
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> String
    -> IO Journey

createNewJourney
    journeyStore
    eventStore
    eventBus
    pickup
    destinationValue = do

    uuid <- nextRandom

    let newJourney =
            Journey
                { journeyId =
                    toString uuid

                , pickupLocation =
                    pickup

                , destination =
                    destinationValue

                , currentState =
                    JourneyCreated

                , assignedDriverId =
                    Nothing
                , selectedOffer =
                     Nothing
                }

    createJourney
        journeyStore
        eventStore
        eventBus
        newJourney

    applyEvent
        journeyStore
        eventStore
        eventBus
        (journeyId newJourney)
        SearchRequested

    --attachMockOffer
      --  journeyStore
      --  eventStore
        --  eventBus
       -- (journeyId newJourney)

    updatedJourney <-
        getJourney
            journeyStore
            (journeyId newJourney)

    case updatedJourney of

        Just journey ->
            pure journey

        Nothing ->
            pure newJourney



selectOffer
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> IO ()

selectOffer
    journeyStore
    eventStore
    eventBus
    journeyKey =

        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            OfferSelectedEvent


confirmJourney
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> IO ()

confirmJourney
    journeyStore
    eventStore
    eventBus
    journeyKey =

        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            BookingConfirmedEvent




assignDriver
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> String
    -> IO ()

assignDriver
    journeyStore
    eventStore
    eventBus
    journeyKey
    driverKey = do

    maybeJourney <-
        getJourney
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

            saveJourney
                journeyStore
                updatedJourney

            applyEvent
                journeyStore
                eventStore
                eventBus
                journeyKey
                DriverAssignedEvent



acceptRide
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> IO ()

acceptRide
    journeyStore
    eventStore
    eventBus
    journeyKey =

        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            DriverAcceptedEvent


startRide
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> IO ()

startRide
    journeyStore
    eventStore
    eventBus
    journeyKey =

        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            RideStartedEvent


completeRide
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> IO ()

completeRide
    journeyStore
    eventStore
    eventBus
    journeyKey =

        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            RideCompletedEvent


cancelRide
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> IO ()

cancelRide
    journeyStore
    eventStore
    eventBus
    journeyKey =

        applyEvent
            journeyStore
            eventStore
            eventBus
            journeyKey
            RideCancelledEvent


attachOfferFromProvider
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> String
    -> String
    -> Int
    -> IO ()

attachOfferFromProvider
    journeyStore
    eventStore
    eventBus
    journeyKey
    driverNameValue
    vehicleTypeValue
    etaValue = do

    maybeJourney <-
        getJourney
            journeyStore
            journeyKey

    case maybeJourney of

        Nothing ->
            pure ()

        Just journey -> do

            let providerOffer =
                    Offer
                        { offerId = "provider-offer"
                        , driverName = driverNameValue
                        , vehicleType = vehicleTypeValue
                        , etaMinutes = etaValue
                        }

            let updatedJourney =
                    journey
                        { selectedOffer =
                            Just providerOffer
                        }

            saveJourney
                journeyStore
                updatedJourney

            applyEvent
                journeyStore
                eventStore
                eventBus
                journeyKey
                OfferReceivedEvent


