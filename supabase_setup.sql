-- Run this in your Supabase SQL Editor
-- Dashboard → SQL Editor → New Query → paste & run

CREATE TABLE coldwell_applications (
  id               BIGSERIAL PRIMARY KEY,
  first_name       TEXT,
  last_name        TEXT,
  phone            TEXT,
  email            TEXT,
  app_date         DATE,
  moving_date      DATE,
  occupation       TEXT,
  occupants        INTEGER,
  has_vehicle      TEXT,
  has_pets         TEXT,
  been_evicted     TEXT,
  addr_street1     TEXT,
  addr_street2     TEXT,
  addr_city        TEXT,
  addr_state       TEXT,
  addr_zip         TEXT,
  payment_methods  TEXT,
  signature_data   TEXT,   -- stores base64 PNG of signature
  submitted_at     TIMESTAMPTZ DEFAULT now()
);

-- Allow anyone to INSERT (submit the form)
ALTER TABLE coldwell_applications ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can submit"
  ON coldwell_applications FOR INSERT
  WITH CHECK (true);

-- Allow reads only via your anon key (admin uses same key in a private page)
CREATE POLICY "Anon can read"
  ON coldwell_applications FOR SELECT
  USING (true);
