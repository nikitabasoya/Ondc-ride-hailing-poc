{-# LANGUAGE OverloadedStrings #-}

module Api.SelectApi
    ( registerSelectRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import qualified Domain.Journey as Journey

import Services.SelectService
import Services.JourneyQueryService

import Domain.Select.SelectResponse

registerSelectRoutes
    :: AppEnv
    -> ScottyM ()

registerSelectRoutes appEnv = do

    post "/journeys/:journeyId/select" $ do

        journeyKey <-
            pathParam "journeyId"

        liftIO $
            runFlow
                appEnv
                (selectOffer journeyKey)

        maybeJourney <-
            liftIO $
                runFlow
                    appEnv
                    (findJourney journeyKey)

        case maybeJourney of

            Nothing ->
                text "Journey not found"

            Just journey ->
                json $
                    SelectResponse
                        { journeyId =
                            Journey.journeyId journey

                        , state =
                            show
                                (Journey.currentState journey)
                        }