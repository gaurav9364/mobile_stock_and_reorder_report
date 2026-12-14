-- One inventory snapshot for June 2026. All quantities are phones.
PRAGMA foreign_keys = ON;

CREATE TABLE inventory (
    store TEXT NOT NULL,
    model TEXT NOT NULL,
    opening_stock INTEGER NOT NULL CHECK (opening_stock >= 0),
    received_units INTEGER NOT NULL CHECK (received_units >= 0),
    reorder_level INTEGER NOT NULL CHECK (reorder_level >= 0),
    target_stock INTEGER NOT NULL CHECK (target_stock > reorder_level),
    PRIMARY KEY (store, model)
);

-- One row is a dated batch of units sold for a store and model.
CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    sale_date TEXT NOT NULL,
    store TEXT NOT NULL,
    model TEXT NOT NULL,
    units INTEGER NOT NULL CHECK (units > 0),
    FOREIGN KEY (store, model) REFERENCES inventory (store, model)
);
