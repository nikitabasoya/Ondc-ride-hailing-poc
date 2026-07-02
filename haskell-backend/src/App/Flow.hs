{-# LANGUAGE GeneralizedNewtypeDeriving #-}

module App.Flow
    ( Flow
    , runFlow
    , asksJourneyStore
    , asksEventStore
    , asksEventBus
    ) where

import Control.Monad.Reader

import App.AppEnv

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

newtype Flow a =
    Flow
        { unFlow :: ReaderT AppEnv IO a
        }
    deriving
        ( Functor
        , Applicative
        , Monad
        , MonadIO
        , MonadReader AppEnv
        )

runFlow
    :: AppEnv
    -> Flow a
    -> IO a
runFlow env (Flow action) =
    runReaderT action env


asksJourneyStore :: Flow JourneyStore
asksJourneyStore =
    asks appJourneyStore


asksEventStore :: Flow EventStore
asksEventStore =
    asks appEventStore


asksEventBus :: Flow EventBus
asksEventBus =
    asks appEventBus