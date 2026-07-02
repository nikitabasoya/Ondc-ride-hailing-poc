module Services.JourneyQueryService
    ( findJourney
    ) where

import App.AppEnv
import App.Flow

import Control.Monad.Reader
import Control.Monad.IO.Class

import Domain.Journey

import Storage.JourneyStorage

findJourney
    :: String
    -> Flow (Maybe Journey)

findJourney
    journeyKey = do

    journeyStore <-
        asks appJourneyStore

    liftIO $
        fetchJourney
            journeyStore
            journeyKey