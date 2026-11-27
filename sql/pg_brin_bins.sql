CREATE EXTENSION pg_brin_bins;

SELECT opcname, amvalidate(oid)
FROM pg_opclass WHERE opcname LIKE '%\_bins\_ops' ORDER BY opcname;

SET TimeZone = 'UTC';

SELECT brin_bins_datetime_value(DATE '2000-01-01');
SELECT brin_bins_datetime_value(TIMESTAMP '2000-01-01 00:00:00');
SELECT brin_bins_datetime_value(TIMESTAMPTZ '2000-01-01 00:00:00+00');

CREATE TABLE bins_opt (v int2);
INSERT INTO bins_opt VALUES (1);
-- not specified
CREATE INDEX ON bins_opt USING brin (v int2_bins_ops);
-- reversed
CREATE INDEX ON bins_opt USING brin
  (v int2_bins_ops (min_boundary_value = 10, max_boundary_value = 0));
-- equal
CREATE INDEX ON bins_opt USING brin
  (v int2_bins_ops (min_boundary_value = 10, max_boundary_value = 10));
-- out of range for int2
CREATE INDEX ON bins_opt USING brin
  (v int2_bins_ops (min_boundary_value = 0, max_boundary_value = 100000));
-- unknown option
CREATE INDEX ON bins_opt USING brin
  (v int2_bins_ops (min_boundary_value = 0, max_boundary_value = 10, foo = 1));
DROP TABLE bins_opt;

CREATE TABLE binstest (
	int2col        int2,
	int4col        int4,
	int8col        int8,
	float4col      float4,
	float8col      float8,
	datecol        date,
	timestampcol   timestamp,
	timestamptzcol timestamptz
) WITH (fillfactor = 10, autovacuum_enabled = off);

INSERT INTO binstest
SELECT b,
       b * 1000,
       b::int8 * 1000000000,
       b / 10.0,
       b / 100.0,
       DATE '2026-01-01' + b,
       TIMESTAMP '2026-01-01 00:00:00' + b * INTERVAL '1 hour',
       TIMESTAMPTZ '2026-01-01 00:00:00+00' + b * INTERVAL '1 hour'
FROM (SELECT (g % 2) * 900 + (g % 100) - 500 AS b
      FROM generate_series(1, 2000) g) s;
-- bands: b in [-500, -401] and [400, 499]

INSERT INTO binstest SELECT NULL FROM generate_series(1, 10);

-- boundaries for date/time columns
SELECT brin_bins_datetime_value(DATE '2026-01-01' - 500) AS date_lo,
       brin_bins_datetime_value(DATE '2026-01-01' + 500) AS date_hi,
       brin_bins_datetime_value(TIMESTAMP '2026-01-01 00:00:00' - INTERVAL '500 hours') AS ts_lo,
       brin_bins_datetime_value(TIMESTAMP '2026-01-01 00:00:00' + INTERVAL '500 hours') AS ts_hi,
       brin_bins_datetime_value(TIMESTAMPTZ '2026-01-01 00:00:00+00' - INTERVAL '500 hours') AS tstz_lo,
       brin_bins_datetime_value(TIMESTAMPTZ '2026-01-01 00:00:00+00' + INTERVAL '500 hours') AS tstz_hi
\gset

CREATE INDEX binsidx ON binstest USING brin (
	int2col        int2_bins_ops        (min_boundary_value = -500, max_boundary_value = 500),
	int4col        int4_bins_ops        (min_boundary_value = -500000, max_boundary_value = 500000),
	int8col        int8_bins_ops        (min_boundary_value = -500000000000, max_boundary_value = 500000000000),
	float4col      float4_bins_ops      (min_boundary_value = -50, max_boundary_value = 50),
	float8col      float8_bins_ops      (min_boundary_value = -5, max_boundary_value = 5),
	datecol        date_bins_ops        (min_boundary_value = :date_lo, max_boundary_value = :date_hi),
	timestampcol   timestamp_bins_ops   (min_boundary_value = :ts_lo, max_boundary_value = :ts_hi),
	timestamptzcol timestamptz_bins_ops (min_boundary_value = :tstz_lo, max_boundary_value = :tstz_hi)
) WITH (pages_per_range = 1);
