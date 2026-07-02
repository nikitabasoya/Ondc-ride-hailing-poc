module Actions.StatusAction
    ( updateStatus
    ) where

import App.Flow

import Domain.Status.StatusRequest

import Services.StatusService


updateStatus
    :: StatusRequest
    -> Flow ()

updateStatus request =

    case status request of

        "DRIVER_ACCEPTED" ->

            acceptRide
                (journeyId request)

        "RIDE_STARTED" ->

            startRide
                (journeyId request)

        "RIDE_COMPLETED" ->

            completeRide
                (journeyId request)

        _ ->

            pure ()