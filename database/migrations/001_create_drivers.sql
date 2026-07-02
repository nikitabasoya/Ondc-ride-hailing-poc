CREATE TABLE drivers (

    id UUID PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    vehicle_number VARCHAR(50) NOT NULL,

    vehicle_type VARCHAR(50) NOT NULL,

    status VARCHAR(20) NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);