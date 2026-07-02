CREATE TABLE ride_requests (

    id UUID PRIMARY KEY,

    journey_id UUID NOT NULL,

    driver_id UUID NOT NULL,

    status VARCHAR(50) NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_request_journey
        FOREIGN KEY (journey_id)
        REFERENCES journeys(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_request_driver
        FOREIGN KEY (driver_id)
        REFERENCES drivers(id)
);