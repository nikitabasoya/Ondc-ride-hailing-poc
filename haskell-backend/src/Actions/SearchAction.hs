module Actions.SearchAction
    ( search
    ) where

import App.Flow

import Domain.Journey (Journey)
import Domain.Search.SearchRequest

import Services.SearchService


search
    :: SearchRequest
    -> Flow Journey

search request =

    createNewJourney
        (pickupLocation request)
        (destinationLocation request)