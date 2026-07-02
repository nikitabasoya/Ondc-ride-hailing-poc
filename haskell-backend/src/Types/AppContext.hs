module Types.AppContext where

import Store.JourneyStore
import Store.EventStore
import Store.EventBus

data AppContext = AppContext
    { journeyStore :: JourneyStore
    , eventStore   :: EventStore
    , eventBus :: EventBus
    }