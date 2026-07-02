{-# LANGUAGE OverloadedStrings #-}

module Api.ConfirmApi
    ( registerConfirmRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import qualified Domain.Journey as Journey

import Services.ConfirmService
import Services.JourneyQueryService

import Domain.Confirm.ConfirmResponse

import qualified Types.OnConfirmRequest as OnConfirm

registerConfirmRoutes
    :: AppEnv
    -> ScottyM ()

registerConfirmRoutes appEnv = do

    post "/journeys/:journeyId/confirm" $ do

        journeyKey <-
            pathParam "journeyId"

        liftIO $
            runFlow
                appEnv
                (confirmJourney journeyKey)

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
                    ConfirmResponse
                        { journeyId =
                            Journey.journeyId journey

                        , state =
                            show
                                (Journey.currentState journey)
                        }


    post "/on-confirm" $ do

        requestBody <-
            jsonData
                :: ActionM OnConfirm.OnConfirmRequest

        liftIO $
            runFlow
                appEnv
                (assignDriver
                    (OnConfirm.journeyId requestBody)
                    (OnConfirm.driverId requestBody))

        text "confirm received"