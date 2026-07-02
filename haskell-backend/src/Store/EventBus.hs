module Store.EventBus where

import Control.Concurrent.STM

type EventBus =
    TChan String

newEventBus :: IO EventBus
newEventBus =
    newBroadcastTChanIO

publishEvent
    :: EventBus
    -> String
    -> IO ()

publishEvent bus message =
    atomically $
        writeTChan bus message

subscribe
    :: EventBus
    -> IO (TChan String)

subscribe bus =
    atomically $
        dupTChan bus