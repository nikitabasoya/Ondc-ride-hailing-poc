module Store.EventStore where

import Data.IORef
import qualified Data.Map as Map

import State.JourneyEvent

type EventStore =
    IORef (Map.Map String [JourneyEvent])

newEventStore :: IO EventStore
newEventStore =
    newIORef Map.empty

appendEvent
    :: EventStore
    -> String
    -> JourneyEvent
    -> IO ()

appendEvent store journeyKey event =
    atomicModifyIORef'
        store
        (\eventsMap ->

            let existingEvents =
                    Map.findWithDefault
                        []
                        journeyKey
                        eventsMap

                updatedEvents =
                    existingEvents ++ [event]

                updatedMap =
                    Map.insert
                        journeyKey
                        updatedEvents
                        eventsMap

            in
                (updatedMap, ())
        )

getEvents
    :: EventStore
    -> String
    -> IO [JourneyEvent]

getEvents store journeyKey = do

    eventsMap <- readIORef store

    pure $
        Map.findWithDefault
            []
            journeyKey
            eventsMap