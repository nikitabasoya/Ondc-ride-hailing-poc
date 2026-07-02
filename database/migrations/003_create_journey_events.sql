CREATE TABLE journey_events (

    id UUID PRIMARY KEY,

    journey_id UUID NOT NULL,

    event_type VARCHAR(100) NOT NULL,

    event_data JSONB,

    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_event_journey
        FOREIGN KEY (journey_id)
        REFERENCES journeys(id)
        ON DELETE CASCADE
);