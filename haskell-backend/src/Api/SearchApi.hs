{-# LANGUAGE OverloadedStrings #-}

module Api.SearchApi
    ( registerSearchRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import qualified Domain.Journey as Journey

import Services.SearchService

import Domain.Search.SearchRequest
import Domain.Search.SearchResponse

import qualified Types.OnSearchRequest as OnSearch

registerSearchRoutes
    :: AppEnv
    -> ScottyM ()

registerSearchRoutes appEnv = do

    post "/search" $ do

        requestBody <-
            jsonData
                :: ActionM SearchRequest

        journey <-
            liftIO $
                runFlow
                    appEnv
                    (createNewJourney
                        (pickupLocation requestBody)
                        (destinationLocation requestBody))

        json $
            SearchResponse
                { journeyId =
                    Journey.journeyId journey

                , state =
                    show
                        (Journey.currentState journey)
                }



    post "/on-search" $ do

        requestBody <-
            jsonData
                :: ActionM OnSearch.OnSearchRequest

        liftIO $
            runFlow
                appEnv
                (attachOfferFromProvider
                    (OnSearch.journeyId requestBody)
                    (OnSearch.driverName requestBody)
                    (OnSearch.vehicleType requestBody)
                    (OnSearch.etaMinutes requestBody))

        text "offer received"