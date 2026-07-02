CREATE TABLE journeys (

    id UUID PRIMARY KEY,

    pickup_location VARCHAR(255) NOT NULL,

    destination VARCHAR(255) NOT NULL,

    state VARCHAR(50) NOT NULL,

    assigned_driver_id UUID,

    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_journey_driver
        FOREIGN KEY (assigned_driver_id)
        REFERENCES drivers(id)
);