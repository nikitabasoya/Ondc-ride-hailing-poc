module Actions.CancelAction
    ( cancel
    ) where

import App.Flow

import Domain.Cancel.CancelRequest

import Services.CancelService


cancel
    :: CancelRequest
    -> Flow ()

cancel request =

    cancelRide
        (journeyId request)