{-# LANGUAGE OverloadedStrings #-}

module Api.StatusApi
    ( registerStatusRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import Actions.StatusAction

import qualified Domain.Status.StatusRequest as StatusRequest

import qualified Types.OnStatusRequest as OnStatus


registerStatusRoutes
    :: AppEnv
    -> ScottyM ()

registerStatusRoutes appEnv = do

    post "/on-status" $ do

        requestBody <-
            jsonData
                :: ActionM OnStatus.OnStatusRequest

        let statusRequest =
                StatusRequest.StatusRequest
                    { StatusRequest.journeyId =
                        OnStatus.journeyId requestBody

                    , StatusRequest.status =
                        OnStatus.status requestBody
                    }

        liftIO $
            runFlow
                appEnv
                (updateStatus statusRequest)

        text "status received"