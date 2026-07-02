module Storage.JourneyStorage
  ( persistJourney
  , fetchJourney
  , updateJourney
  ) where

import Domain.Journey
import Store.JourneyStore

persistJourney
  :: JourneyStore
  -> Journey
  -> IO ()
persistJourney =
  saveJourney


fetchJourney
  :: JourneyStore
  -> String
  -> IO (Maybe Journey)
fetchJourney =
  getJourney


updateJourney
  :: JourneyStore
  -> Journey
  -> IO ()
updateJourney =
  saveJourney