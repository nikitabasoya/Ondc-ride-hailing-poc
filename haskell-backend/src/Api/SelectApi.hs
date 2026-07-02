{-# LANGUAGE OverloadedStrings #-}

module Api.SelectApi
    ( registerSelectRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import qualified Domain.Journey as Journey

import Actions.SelectAction
import Actions.JourneyAction

import qualified Beckn.BecknResponse as BecknResponse

import qualified Domain.Select.SelectRequest as SelectRequest
import qualified Domain.Select.SelectResponse as SelectResponse

import Infrastructure.ContextBuilder


registerSelectRoutes
    :: AppEnv
    -> ScottyM ()

registerSelectRoutes appEnv = do

    post "/journeys/:journeyId/select" $ do

        journeyKey <-
            pathParam "journeyId"

        let request =
                SelectRequest.SelectRequest
                    { SelectRequest.journeyId =
                        journeyKey
                    }

        liftIO $
            runFlow
                appEnv
                (select request)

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
                            "select"

                let responseMessage =
                        SelectResponse.SelectResponse
                            { SelectResponse.journeyId =
                                Journey.journeyId journey

                            , SelectResponse.state =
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