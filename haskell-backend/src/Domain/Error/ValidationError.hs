module Domain.Error.ValidationError where

data ValidationError
    = EmptyPickupLocation
    | EmptyDestinationLocation
    | SamePickupAndDestination
    | InvalidPickupLocation
    | InvalidDestinationLocation
    deriving (Eq, Show)