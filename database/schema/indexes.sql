CREATE INDEX idx_journeys_state
ON journeys(state);

CREATE INDEX idx_events_journey_id
ON journey_events(journey_id);

CREATE INDEX idx_events_type
ON journey_events(event_type);

CREATE INDEX idx_requests_driver
ON ride_requests(driver_id);

CREATE INDEX idx_requests_journey
ON ride_requests(journey_id);