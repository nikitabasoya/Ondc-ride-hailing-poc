{-# LANGUAGE OverloadedStrings #-}

module Api.ConfirmApi
    ( registerConfirmRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import qualified Domain.Journey as Journey

import Actions.ConfirmAction
import Actions.JourneyAction

import qualified Beckn.BecknResponse as BecknResponse

import qualified Domain.Confirm.ConfirmRequest as ConfirmRequest
import qualified Domain.Confirm.ConfirmResponse as ConfirmResponse

import Infrastructure.ContextBuilder

import qualified Types.OnConfirmRequest as OnConfirm


registerConfirmRoutes
    :: AppEnv
    -> ScottyM ()

registerConfirmRoutes appEnv = do

    post "/journeys/:journeyId/confirm" $ do

        journeyKey <-
            pathParam "journeyId"

        let confirmRequest =
                ConfirmRequest.ConfirmRequest
                    { ConfirmRequest.journeyId =
                        journeyKey
                    }

        liftIO $
            runFlow
                appEnv
                (confirm confirmRequest)

        maybeJourney <-
            liftIO $
                runFlow
                    appEnv
                    (getJourney journeyKey)

        case maybeJourney of

            Nothing ->
                text "Journey not found"

            Just journey -> do

                responseContext <-
                    liftIO $
                        buildContext
                            "confirm"

                let responseMessage =
                        ConfirmResponse.ConfirmResponse
                            { ConfirmResponse.journeyId =
                                Journey.journeyId journey

                            , ConfirmResponse.state =
                                show
                                    (Journey.currentState journey)
                            }

                json $
                    BecknResponse.BecknResponse
                        { BecknResponse.context =
                            responseContext

                        , BecknResponse.message =
                            responseMessage
                        }



    post "/on-confirm" $ do

        requestBody <-
            jsonData
                :: ActionM OnConfirm.OnConfirmRequest

        liftIO $
            runFlow
                appEnv
                (assign
                    (OnConfirm.journeyId requestBody)
                    (OnConfirm.driverId requestBody))

        text "confirm received"