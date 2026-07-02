{-# LANGUAGE OverloadedStrings #-}

module Api.CustomerApi where

import Web.Scotty

import Store.EventBus

import Control.Concurrent.STM
import qualified Data.Text.Lazy as TL

import qualified Domain.Offer as Offer

import App.AppEnv

import Services.SearchRideService
import Services.SelectRideService
import Services.ConfirmRideService
import Services.StatusRideService
import Services.CancelRideService
import Services.JourneyQueryService

import Types.SearchRideRequest
import Types.SearchRideResponse
import Types.GetJourneyResponse
import Types.JourneyEventsResponse
import Types.OfferResponse
import Types.SelectOfferResponse
import Types.ConfirmRideResponse

import qualified Types.OnSearchRequest as OnSearch
import qualified Types.OnConfirmRequest as OnConfirm
import qualified Types.OnStatusRequest as OnStatus
import qualified Types.OnCancelRequest as OnCancel

import Services.EventService


import State.JourneyEvent

import qualified Domain.Journey as Journey


registerCustomerRoutes
    :: AppContext
    -> ScottyM ()

registerCustomerRoutes appContext = do

    post "/search" $ do

        requestBody <-
            jsonData
                :: ActionM SearchRideRequest

        journey <-
            liftIO $
                createNewJourney
                    (journeyStore appContext)
                    (eventStore appContext)
                    (eventBus appContext)
                    (pickupLocation requestBody)
                    (destination requestBody)

        liftIO $
            sendSearchToProvider
                (Journey.journeyId journey)

        json $
            SearchRideResponse
                { journeyId =
                    Journey.journeyId journey

                , state =
                    show
                        (Journey.currentState journey)
                }



    post "/on-search" $ do

        requestBody <-
            jsonData
                :: ActionM OnSearch.OnSearchRequest

        liftIO $
            attachOfferFromProvider
                (journeyStore appContext)
                (eventStore appContext)
                (eventBus appContext)
                (OnSearch.journeyId requestBody)
                (OnSearch.driverName requestBody)
                (OnSearch.vehicleType requestBody)
                (OnSearch.etaMinutes requestBody)

        text "offer received"




    get "/journeys/:journeyId" $ do

        journeyKey <-
            pathParam "journeyId"

        maybeJourney <-
            liftIO $
                findJourney
                    (journeyStore appContext)
                    journeyKey

        case maybeJourney of

            Nothing ->
                text "Journey not found"

            Just journey ->
                json $
                    GetJourneyResponse
                        { responseJourneyId =
                            Journey.journeyId journey

                        , responsePickupLocation =
                            Journey.pickupLocation journey

                        , responseDestination =
                            Journey.destination journey

                        , responseState =
                            show
                                (Journey.currentState journey)
                        }



    get "/journeys/:journeyId/events" $ do

        journeyKey <-
            pathParam "journeyId"

        journeyEvents <-
            liftIO $
                getTimeline
                    (eventStore appContext)
                    journeyKey

        json $
            JourneyEventsResponse
                { events =
                    map show journeyEvents
                }



    get "/journeys/:journeyId/offer" $ do

        journeyKey <-
            pathParam "journeyId"

        maybeJourney <-
            liftIO $
                findJourney
                    (journeyStore appContext)
                    journeyKey

        case maybeJourney of

            Nothing ->
                text "Journey not found"

            Just journey ->

                case Journey.selectedOffer journey of

                    Nothing ->
                        text "Offer not available"

                    Just offer ->
                        json $
                            OfferResponse
                                { responseOfferId =
                                    Offer.offerId offer

                                , responseDriverName =
                                    Offer.driverName offer

                                , responseVehicleType =
                                    Offer.vehicleType offer

                                , responseEtaMinutes =
                                    Offer.etaMinutes offer
                                }


    post "/journeys/:journeyId/select" $ do

        journeyKey <-
            pathParam "journeyId"

        liftIO $
            selectOffer
                (journeyStore appContext)
                (eventStore appContext)
                (eventBus appContext)
                journeyKey

        maybeJourney <-
            liftIO $
                findJourney
                    (journeyStore appContext)
                    journeyKey

        case maybeJourney of

            Nothing ->
                text "Journey not found"

            Just journey ->
                json $
                    SelectOfferResponse
                        { selectedJourneyId =
                            Journey.journeyId journey

                        , selectedState =
                            show
                                (Journey.currentState journey)
                        }





    post "/journeys/:journeyId/confirm" $ do

        journeyKey <-
            pathParam "journeyId"

        liftIO $
            confirmJourney
                (journeyStore appContext)
                (eventStore appContext)
                (eventBus appContext)
                journeyKey

        liftIO $
            sendConfirmToProvider
                journeyKey

        maybeJourney <-
            liftIO $
                findJourney
                    (journeyStore appContext)
                    journeyKey

        case maybeJourney of

            Nothing ->
                text "Journey not found"

            Just journey -> do

                json $
                    ConfirmRideResponse
                        { confirmedJourneyId =
                            Journey.journeyId journey

                        , confirmedState =
                            show
                                (Journey.currentState journey)
                        }



    post "/on-confirm" $ do

        requestBody <-
            jsonData
                :: ActionM OnConfirm.OnConfirmRequest

        liftIO $ do

            applyEvent
                (journeyStore appContext)
                (eventStore appContext)
                (eventBus appContext)
                (OnConfirm.journeyId requestBody)
                BookingConfirmedEvent

            assignDriver
                (journeyStore appContext)
                (eventStore appContext)
                (eventBus appContext)
                (OnConfirm.journeyId requestBody)
                (OnConfirm.driverId requestBody)

        text "confirm received"



    get "/events/stream" $ do

        subscriber <-
            liftIO $
                subscribe
                    (eventBus appContext)

        eventMessage <-
            liftIO $
                atomically $
                    readTChan subscriber

        text $
            TL.pack eventMessage


    post "/on-status" $ do

        requestBody <-
            jsonData
                :: ActionM OnStatus.OnStatusRequest

        liftIO $

            case OnStatus.status requestBody of

                "DRIVER_ACCEPTED" ->
                    acceptRide
                        (journeyStore appContext)
                        (eventStore appContext)
                        (eventBus appContext)
                        (OnStatus.journeyId requestBody)

                "RIDE_STARTED" ->
                    startRide
                        (journeyStore appContext)
                        (eventStore appContext)
                        (eventBus appContext)
                        (OnStatus.journeyId requestBody)

                "RIDE_COMPLETED" ->
                    completeRide
                        (journeyStore appContext)
                        (eventStore appContext)
                        (eventBus appContext)
                        (OnStatus.journeyId requestBody)

                _ ->
                    pure ()

        text "status received"



    post "/journeys/:journeyId/cancel" $ do

        journeyKey <-
            pathParam "journeyId"

        liftIO $
            sendCancelToProvider
                journeyKey

        text "cancel requested"




    post "/on-cancel" $ do

        requestBody <-
            jsonData
                :: ActionM OnCancel.OnCancelRequest

        liftIO $
            cancelRide
                (journeyStore appContext)
                (eventStore appContext)
                (eventBus appContext)
                (OnCancel.journeyId requestBody)

        text "cancel received"