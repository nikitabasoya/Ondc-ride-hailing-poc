{-# LANGUAGE OverloadedStrings #-}

module Api.StatusApi
    ( registerStatusRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import Services.StatusService

import qualified Types.OnStatusRequest as OnStatus

registerStatusRoutes
    :: AppEnv
    -> ScottyM ()

registerStatusRoutes appEnv = do

    post "/on-status" $ do

        requestBody <-
            jsonData
                :: ActionM OnStatus.OnStatusRequest

        liftIO $
            runFlow
                appEnv $

                case OnStatus.status requestBody of

                    "DRIVER_ACCEPTED" ->
                        acceptRide
                            (OnStatus.journeyId requestBody)

                    "RIDE_STARTED" ->
                        startRide
                            (OnStatus.journeyId requestBody)

                    "RIDE_COMPLETED" ->
                        completeRide
                            (OnStatus.journeyId requestBody)

                    _ ->
                        pure ()

        text "status received"