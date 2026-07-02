module Store.JourneyStore where

import Data.IORef
import qualified Data.Map as Map

import Domain.Journey

type JourneyStore =
    IORef (Map.Map String Journey)

newJourneyStore :: IO JourneyStore
newJourneyStore =
    newIORef Map.empty

saveJourney
    :: JourneyStore
    -> Journey
    -> IO ()

saveJourney store journey =
    atomicModifyIORef'
        store
        (\journeys ->
            ( Map.insert
                (journeyId journey)
                journey
                journeys
            , ()
            )
        )

getJourney
    :: JourneyStore
    -> String
    -> IO (Maybe Journey)

getJourney store journeyKey =
    Map.lookup journeyKey <$> readIORef store