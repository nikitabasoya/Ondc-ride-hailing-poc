{-# LANGUAGE OverloadedStrings #-}

module Api.CancelApi
    ( registerCancelRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import Actions.CancelAction

import qualified Domain.Cancel.CancelRequest as CancelRequest

import qualified Types.OnCancelRequest as OnCancel


registerCancelRoutes
    :: AppEnv
    -> ScottyM ()

registerCancelRoutes appEnv = do

    post "/journeys/:journeyId/cancel" $ do

        journeyKey <-
            pathParam "journeyId"

        let cancelRequest =
                CancelRequest.CancelRequest
                    { CancelRequest.journeyId =
                        journeyKey
                    }

        liftIO $
            runFlow
                appEnv
                (cancel cancelRequest)

        text "cancel requested"



    post "/on-cancel" $ do

        requestBody <-
            jsonData
                :: ActionM OnCancel.OnCancelRequest

        let cancelRequest =
                CancelRequest.CancelRequest
                    { CancelRequest.journeyId =
                        OnCancel.journeyId requestBody
                    }

        liftIO $
            runFlow
                appEnv
                (cancel cancelRequest)

        text "cancel received"