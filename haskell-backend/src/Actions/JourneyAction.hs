module Actions.JourneyAction
    ( getJourney
    ) where

import App.Flow

import Domain.Journey

import Services.JourneyQueryService


getJourney
    :: String
    -> Flow (Maybe Journey)

getJourney =
    findJourney