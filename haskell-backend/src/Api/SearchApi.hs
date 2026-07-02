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

import qualified Beckn.BecknRequest as BecknRequest

import Infrastructure.MessageBuilder
import Infrastructure.AckBuilder

import qualified Types.OnSearchRequest as OnSearch


registerSearchRoutes
    :: AppEnv
    -> ScottyM ()

registerSearchRoutes appEnv = do

    post "/search" $ do

        becknRequest <-
            jsonData
                :: ActionM (BecknRequest.BecknRequest SearchRequest)

        let requestBody =
                BecknRequest.message becknRequest

        journey <-
            liftIO $
                runFlow
                    appEnv
                    (createNewJourney
                        (pickupLocation requestBody)
                        (destinationLocation requestBody))

        let responseMessage =
                SearchResponse
                    { journeyId =
                        Journey.journeyId journey

                    , transactionId =
                        ""

                    , messageId =
                        ""

                    , state =
                        show
                            (Journey.currentState journey)
                    }

        response <-
            liftIO $
                buildResponse
                    "search"
                    responseMessage

        json response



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

        ack <-
            liftIO $
                buildAckResponse
                    "on_search"

        json ack