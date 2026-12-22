CREATE TABLE dim_channels (
    channel_id      INT PRIMARY KEY,
    channel_name    VARCHAR(50) NOT NULL, -- Instagram, WhatsApp, Class Rep, Poster, Walk-in
    allocated_inr   NUMERIC(10,2) NOT NULL
);

CREATE TABLE dim_events (
    event_id        INT PRIMARY KEY,
    track_name      VARCHAR(50) NOT NULL, -- Flagship, Workshop, Panel, Stall
    budget_inr      NUMERIC(10,2) NOT NULL,
    capacity        INT NOT NULL
);

CREATE TABLE fact_registrations (
    reg_sk          BIGINT PRIMARY KEY,   -- Anonymised surrogate key (no PII)
    event_id        INT REFERENCES dim_events(event_id),
    channel_id      INT REFERENCES dim_channels(channel_id),
    reg_day_offset  INT NOT NULL,         -- Days before event (e.g., -14 to 0)
    checked_in      BOOLEAN NOT NULL,
    rating_1_to_5   SMALLINT CHECK (rating_1_to_5 BETWEEN 1 AND 5)
);

CREATE TABLE fact_spend (
    spend_id        BIGINT PRIMARY KEY,
    event_id        INT REFERENCES dim_events(event_id),
    channel_id      INT REFERENCES dim_channels(channel_id),
    actual_inr      NUMERIC(10,2) NOT NULL,
    category        VARCHAR(40) NOT NULL  -- Ads, Print, Logistics, Hospitality
);
