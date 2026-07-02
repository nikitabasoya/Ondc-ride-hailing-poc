{-# LANGUAGE GeneralizedNewtypeDeriving #-}

module Infrastructure.UUID
    ( generateJourneyId
    , generateTransactionId
    , generateMessageId
    ) where

import Data.UUID
import Data.UUID.V4

generateJourneyId :: IO String
generateJourneyId =
    toString <$> nextRandom

generateTransactionId :: IO String
generateTransactionId =
    toString <$> nextRandom

generateMessageId :: IO String
generateMessageId =
    toString <$> nextRandom