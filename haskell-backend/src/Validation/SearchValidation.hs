module Validation.SearchValidation
    ( validateSearchRide
    ) where

import Domain.Request.SearchRequest
import Domain.Error.ValidationError

validateSearchRide
    :: SearchRequest
    -> Either ValidationError SearchRequest

validateSearchRide request

    | null (pickupLocation request) =
        Left EmptyPickupLocation

    | null (destinationLocation request) =
        Left EmptyDestinationLocation

    | pickupLocation request == destinationLocation request =
        Left SamePickupAndDestination

    | otherwise =
        Right request