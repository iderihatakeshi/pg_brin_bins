/* pg_brin_bins--1.0.sql */

-- complain if script is sourced in psql, rather than via CREATE EXTENSION
\echo Use "CREATE EXTENSION pg_brin_bins" to load this file. \quit

CREATE FUNCTION brin_bins_opcinfo(internal)
RETURNS internal
AS 'MODULE_PATHNAME'
LANGUAGE C STRICT IMMUTABLE;

CREATE FUNCTION brin_bins_add_value(internal, internal, internal, internal)
RETURNS bool
AS 'MODULE_PATHNAME'
LANGUAGE C STRICT IMMUTABLE;

CREATE FUNCTION brin_bins_consistent(internal, internal, internal, int4)
RETURNS bool
AS 'MODULE_PATHNAME'
LANGUAGE C STRICT IMMUTABLE;

CREATE FUNCTION brin_bins_union(internal, internal, internal)
RETURNS bool
AS 'MODULE_PATHNAME'
LANGUAGE C STRICT IMMUTABLE;

CREATE FUNCTION brin_bins_options(internal)
RETURNS void
AS 'MODULE_PATHNAME'
LANGUAGE C IMMUTABLE;

-- helper function to set up boundaries for datetime coulmn

CREATE FUNCTION brin_bins_datetime_value(date)
RETURNS float8
AS 'MODULE_PATHNAME', 'brin_bins_datetime_value_date'
LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE;

CREATE FUNCTION brin_bins_datetime_value(timestamp)
RETURNS float8
AS 'MODULE_PATHNAME', 'brin_bins_datetime_value_timestamp'
LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE;

CREATE FUNCTION brin_bins_datetime_value(timestamptz)
RETURNS float8
AS 'MODULE_PATHNAME', 'brin_bins_datetime_value_timestamptz'
LANGUAGE C IMMUTABLE STRICT PARALLEL SAFE;

-- CREATE OPERATOR FAMILY and OPERATOR CLASS

CREATE OPERATOR FAMILY integer_bins_ops USING brin;

CREATE OPERATOR CLASS int2_bins_ops
	FOR TYPE int2 USING brin FAMILY integer_bins_ops AS
	OPERATOR 1  <,
	OPERATOR 2  <=,
	OPERATOR 3  =,
	OPERATOR 4  >=,
	OPERATOR 5  >,
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

CREATE OPERATOR CLASS int4_bins_ops
	FOR TYPE int4 USING brin FAMILY integer_bins_ops AS
	OPERATOR 1  <,
	OPERATOR 2  <=,
	OPERATOR 3  =,
	OPERATOR 4  >=,
	OPERATOR 5  >,
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

CREATE OPERATOR CLASS int8_bins_ops
	FOR TYPE int8 USING brin FAMILY integer_bins_ops AS
	OPERATOR 1  <,
	OPERATOR 2  <=,
	OPERATOR 3  =,
	OPERATOR 4  >=,
	OPERATOR 5  >,
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

ALTER OPERATOR FAMILY integer_bins_ops USING brin ADD
	OPERATOR 1  < (int2, int4),
	OPERATOR 1  < (int2, int8),
	OPERATOR 1  < (int4, int2),
	OPERATOR 1  < (int4, int8),
	OPERATOR 1  < (int8, int2),
	OPERATOR 1  < (int8, int4),
	OPERATOR 2  <= (int2, int4),
	OPERATOR 2  <= (int2, int8),
	OPERATOR 2  <= (int4, int2),
	OPERATOR 2  <= (int4, int8),
	OPERATOR 2  <= (int8, int2),
	OPERATOR 2  <= (int8, int4),
	OPERATOR 3  = (int2, int4),
	OPERATOR 3  = (int2, int8),
	OPERATOR 3  = (int4, int2),
	OPERATOR 3  = (int4, int8),
	OPERATOR 3  = (int8, int2),
	OPERATOR 3  = (int8, int4),
	OPERATOR 4  >= (int2, int4),
	OPERATOR 4  >= (int2, int8),
	OPERATOR 4  >= (int4, int2),
	OPERATOR 4  >= (int4, int8),
	OPERATOR 4  >= (int8, int2),
	OPERATOR 4  >= (int8, int4),
	OPERATOR 5  > (int2, int4),
	OPERATOR 5  > (int2, int8),
	OPERATOR 5  > (int4, int2),
	OPERATOR 5  > (int4, int8),
	OPERATOR 5  > (int8, int2),
	OPERATOR 5  > (int8, int4);

CREATE OPERATOR FAMILY float_bins_ops USING brin;

CREATE OPERATOR CLASS float4_bins_ops
	FOR TYPE float4 USING brin FAMILY float_bins_ops AS
	OPERATOR 1  <,
	OPERATOR 2  <=,
	OPERATOR 3  =,
	OPERATOR 4  >=,
	OPERATOR 5  >,
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

CREATE OPERATOR CLASS float8_bins_ops
	FOR TYPE float8 USING brin FAMILY float_bins_ops AS
	OPERATOR 1  <,
	OPERATOR 2  <=,
	OPERATOR 3  =,
	OPERATOR 4  >=,
	OPERATOR 5  >,
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

ALTER OPERATOR FAMILY float_bins_ops USING brin ADD
	OPERATOR 1  < (float4, float8),
	OPERATOR 1  < (float8, float4),
	OPERATOR 2  <= (float4, float8),
	OPERATOR 2  <= (float8, float4),
	OPERATOR 3  = (float4, float8),
	OPERATOR 3  = (float8, float4),
	OPERATOR 4  >= (float4, float8),
	OPERATOR 4  >= (float8, float4),
	OPERATOR 5  > (float4, float8),
	OPERATOR 5  > (float8, float4);

CREATE OPERATOR FAMILY datetime_bins_ops USING brin;

CREATE OPERATOR CLASS date_bins_ops
	FOR TYPE date USING brin FAMILY datetime_bins_ops AS
	OPERATOR 1  < (date, date),
	OPERATOR 2  <= (date, date),
	OPERATOR 3  = (date, date),
	OPERATOR 4  >= (date, date),
	OPERATOR 5  > (date, date),
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

CREATE OPERATOR CLASS timestamp_bins_ops
	FOR TYPE timestamp USING brin FAMILY datetime_bins_ops AS
	OPERATOR 1  < (timestamp, timestamp),
	OPERATOR 2  <= (timestamp, timestamp),
	OPERATOR 3  = (timestamp, timestamp),
	OPERATOR 4  >= (timestamp, timestamp),
	OPERATOR 5  > (timestamp, timestamp),
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

CREATE OPERATOR CLASS timestamptz_bins_ops
	FOR TYPE timestamptz USING brin FAMILY datetime_bins_ops AS
	OPERATOR 1  < (timestamptz, timestamptz),
	OPERATOR 2  <= (timestamptz, timestamptz),
	OPERATOR 3  = (timestamptz, timestamptz),
	OPERATOR 4  >= (timestamptz, timestamptz),
	OPERATOR 5  > (timestamptz, timestamptz),
	FUNCTION 1  brin_bins_opcinfo(internal),
	FUNCTION 2  brin_bins_add_value(internal, internal, internal, internal),
	FUNCTION 3  brin_bins_consistent(internal, internal, internal, int4),
	FUNCTION 4  brin_bins_union(internal, internal, internal),
	FUNCTION 5  brin_bins_options(internal);

ALTER OPERATOR FAMILY datetime_bins_ops USING brin ADD
	OPERATOR 1  < (date, timestamp),
	OPERATOR 1  < (date, timestamptz),
	OPERATOR 1  < (timestamp, date),
	OPERATOR 1  < (timestamp, timestamptz),
	OPERATOR 1  < (timestamptz, date),
	OPERATOR 1  < (timestamptz, timestamp),
	OPERATOR 2  <= (date, timestamp),
	OPERATOR 2  <= (date, timestamptz),
	OPERATOR 2  <= (timestamp, date),
	OPERATOR 2  <= (timestamp, timestamptz),
	OPERATOR 2  <= (timestamptz, date),
	OPERATOR 2  <= (timestamptz, timestamp),
	OPERATOR 3  = (date, timestamp),
	OPERATOR 3  = (date, timestamptz),
	OPERATOR 3  = (timestamp, date),
	OPERATOR 3  = (timestamp, timestamptz),
	OPERATOR 3  = (timestamptz, date),
	OPERATOR 3  = (timestamptz, timestamp),
	OPERATOR 4  >= (date, timestamp),
	OPERATOR 4  >= (date, timestamptz),
	OPERATOR 4  >= (timestamp, date),
	OPERATOR 4  >= (timestamp, timestamptz),
	OPERATOR 4  >= (timestamptz, date),
	OPERATOR 4  >= (timestamptz, timestamp),
	OPERATOR 5  > (date, timestamp),
	OPERATOR 5  > (date, timestamptz),
	OPERATOR 5  > (timestamp, date),
	OPERATOR 5  > (timestamp, timestamptz),
	OPERATOR 5  > (timestamptz, date),
	OPERATOR 5  > (timestamptz, timestamp);