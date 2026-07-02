module Actions.SelectAction
    ( select
    ) where

import App.Flow

import Domain.Select.SelectRequest

import Services.SelectService


select
    :: SelectRequest
    -> Flow ()

select request =

    selectOffer
        (journeyId request)