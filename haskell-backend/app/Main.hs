{-# LANGUAGE OverloadedStrings #-}

module Main where

import Web.Scotty
import Network.Wai.Handler.Warp (run)

import Network.Wai.Middleware.Cors

import Infrastructure.Logger

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

import Api.CustomerApi
import Api.SseApi

import Types.AppContext

main :: IO ()
main = do

    logInfo "Starting ONDC Ride-Hailing PoC"

    journeyStoreInstance <-
        newJourneyStore

    eventStoreInstance <-
        newEventStore

    eventBusInstance <-
        newEventBus

    let appContext =
            AppContext
                { journeyStore =
                    journeyStoreInstance

                , eventStore =
                    eventStoreInstance

                , eventBus =
                    eventBusInstance
                    
                }

    logInfo "Application Context Initialized"

    app <- scottyApp $ do

        get "/" $ do
            text "ONDC Ride-Hailing Backend Running"

        registerCustomerRoutes
            appContext

        registerSseRoutes
            appContext

    let corsPolicy =
            cors
                (const $
                    Just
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
                            })

    run 8080 (corsPolicy app)