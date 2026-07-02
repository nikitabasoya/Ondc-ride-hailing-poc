module Actions.InitAction
    ( initialize
    ) where

import App.Flow

import Domain.Init.InitRequest


initialize
    :: InitRequest
    -> Flow ()

initialize _ =
    pure ()