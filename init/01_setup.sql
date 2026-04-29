CREATE EXTENSION IF NOT EXISTS vector;

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS intermediate;
CREATE SCHEMA IF NOT EXISTS marts;
CREATE SCHEMA IF NOT EXISTS vectors;

CREATE TABLE IF NOT EXISTS raw.users (
    user_id INTEGER PRIMARY KEY,
    gender TEXT,
    age INTEGER,
    occupation INTEGER,
    zip_code TEXT,
    loaded_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS raw.items (
    item_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genres TEXT,
    loaded_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS raw.events (
    event_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL,
    rating SMALLINT CHECK (rating BETWEEN 1 AND 5),
    rated_at TIMESTAMP NOT NULL,
    loaded_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_events_user_id ON raw.events (user_id);
CREATE INDEX IF NOT EXISTS idx_events_item_id ON raw.events (item_id);
CREATE INDEX IF NOT EXISTS idx_events_rated_at ON raw.events (rated_at);

CREATE TABLE IF NOT EXISTS vectors.item_embeddings (
    item_id INTEGER PRIMARY KEY,
    embedding VECTOR(384),
    model_name TEXT NOT NULL,
    embedded_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS vectors.user_embeddings (
    user_id INTEGER PRIMARY KEY,
    embedding VECTOR(384),
    model_name TEXT NOT NULL,
    embedded_at TIMESTAMP DEFAULT NOW()
);
