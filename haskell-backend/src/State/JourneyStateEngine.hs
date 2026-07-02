module State.JourneyStateEngine
    ( applyEvent
    ) where

import Domain.Journey

import Storage.JourneyStorage

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

import State.JourneyEvent
import State.StateTransitionService

import Services.EventService


applyEvent
    :: JourneyStore
    -> EventStore
    -> EventBus
    -> String
    -> JourneyEvent
    -> IO ()

applyEvent
    journeyStore
    eventStore
    eventBus
    journeyKey
    event = do

    maybeJourney <-
        fetchJourney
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

                    updateJourney
                        journeyStore
                        updatedJourney

                    recordEvent
                        eventStore
                        eventBus
                        journeyKey
                        event