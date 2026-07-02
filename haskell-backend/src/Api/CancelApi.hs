{-# LANGUAGE OverloadedStrings #-}

module Api.CancelApi
    ( registerCancelRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import Services.CancelService

import qualified Types.OnCancelRequest as OnCancel

registerCancelRoutes
    :: AppEnv
    -> ScottyM ()

registerCancelRoutes appEnv = do

    post "/journeys/:journeyId/cancel" $ do

        journeyKey <-
            pathParam "journeyId"

        liftIO $
            runFlow
                appEnv
                (cancelRide journeyKey)

        text "cancel requested"


    post "/on-cancel" $ do

        requestBody <-
            jsonData
                :: ActionM OnCancel.OnCancelRequest

        liftIO $
            runFlow
                appEnv
                (cancelRide
                    (OnCancel.journeyId requestBody))

        text "cancel received"