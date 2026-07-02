module Services.EventService where

import Store.EventStore
import Store.EventBus

import State.JourneyEvent

recordEvent
    :: EventStore
    -> EventBus
    -> String
    -> JourneyEvent
    -> IO ()

recordEvent store bus journeyId event = do

    appendEvent
        store
        journeyId
        event

    publishEvent
        bus
        (show event)

getTimeline
    :: EventStore
    -> String
    -> IO [JourneyEvent]

getTimeline =
    getEvents