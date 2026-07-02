module Actions.ConfirmAction
    ( confirm
    , assign
    ) where

import App.Flow

import Domain.Confirm.ConfirmRequest

import Services.ConfirmService


confirm
    :: ConfirmRequest
    -> Flow ()

confirm request =

    confirmJourney
        (journeyId request)


assign
    :: String
    -> String
    -> Flow ()

assign =
    assignDriver