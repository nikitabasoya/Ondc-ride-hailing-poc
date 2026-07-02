{-# LANGUAGE OverloadedStrings #-}

module App.Server
    ( buildServer
    ) where

import Web.Scotty

import Network.Wai (Application)
import Network.Wai.Middleware.Cors

import App.AppEnv

import Api.SearchApi
import Api.JourneyApi
import Api.SelectApi
import Api.ConfirmApi
import Api.StatusApi
import Api.CancelApi
import Api.SseApi


buildServer
    :: AppEnv
    -> IO Application

buildServer appEnv = do

    application <-
        scottyApp $ do

            get "/" $
                text "ONDC Ride-Hailing Backend Running"

            registerSearchRoutes
                appEnv

            registerJourneyRoutes
                appEnv

            registerSelectRoutes
                appEnv

            registerConfirmRoutes
                appEnv

            registerStatusRoutes
                appEnv

            registerCancelRoutes
                appEnv

            registerSseRoutes
                appEnv

    pure $
        cors
            (const $
                Just $
                    simpleCorsResourcePolicy
                        { corsOrigins =
                            Just
                                ( [ "http://localhost:5173" ]
                                , True
                                )

                        , corsRequestHeaders =
                            [ "Content-Type"
                            ]

                        , corsMethods =
                            [ "GET"
                            , "POST"
                            , "PUT"
                            , "DELETE"
                            , "OPTIONS"
                            ]
                        }
            )
            application