{-# LANGUAGE OverloadedStrings #-}

module Api.JourneyApi
    ( registerJourneyRoutes
    ) where

import Web.Scotty

import App.AppEnv
import App.Flow

import qualified Domain.Journey as Journey
import qualified Domain.Offer as Offer

import Actions.JourneyAction

import Types.GetJourneyResponse
import Types.JourneyEventsResponse
import Types.OfferResponse

import Services.EventService


registerJourneyRoutes
    :: AppEnv
    -> ScottyM ()

registerJourneyRoutes appEnv = do

    ------------------------------------------------------------------
    -- Get Journey
    ------------------------------------------------------------------

    get "/journeys/:journeyId" $ do

        journeyKey <-
            pathParam "journeyId"

        maybeJourney <-
            liftIO $
                runFlow
                    appEnv
                    (getJourney journeyKey)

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

    ------------------------------------------------------------------
    -- Journey Timeline
    ------------------------------------------------------------------

    get "/journeys/:journeyId/events" $ do

        journeyKey <-
            pathParam "journeyId"

        journeyEvents <-
            liftIO $
                getTimeline
                    (appEventStore appEnv)
                    journeyKey

        json $
            JourneyEventsResponse
                { events =
                    map show journeyEvents
                }

    ------------------------------------------------------------------
    -- Selected Offer
    ------------------------------------------------------------------

    get "/journeys/:journeyId/offer" $ do

        journeyKey <-
            pathParam "journeyId"

        maybeJourney <-
            liftIO $
                runFlow
                    appEnv
                    (getJourney journeyKey)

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