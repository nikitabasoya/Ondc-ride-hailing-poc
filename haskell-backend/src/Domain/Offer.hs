module Domain.Offer where

data Offer = Offer
    { offerId :: String
    , driverName :: String
    , vehicleType :: String
    , etaMinutes :: Int
    }
    deriving (Show)