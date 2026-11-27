# pg_brin_bins/Makefile

MODULE_big = pg_brin_bins
OBJS = \
	$(WIN32RES) \
	pg_brin_bins.o

EXTENSION = pg_brin_bins
DATA = pg_brin_bins--1.0.sql
PGFILEDESC = "pg_brin_bins - BRIN operator classes storing a bitmap of value bins"

REGRESS = pg_brin_bins

PG_CONFIG = pg_config
PGXS := $(shell $(PG_CONFIG) --pgxs)
include $(PGXS)