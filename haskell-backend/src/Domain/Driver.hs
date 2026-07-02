module Domain.Driver where

data DriverStatus
    = ONLINE
    | OFFLINE
    | BUSY
    deriving (Show, Eq)

data Driver = Driver
    { driverId :: String
    , driverName :: String
    , vehicleNumber :: String
    , vehicleType :: String
    , driverStatus :: DriverStatus
    }
    deriving (Show)