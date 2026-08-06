# Query Planner Pathologies

A standalone collection of five parameterized query pathologies for DuckDB,
PostgreSQL, and MySQL.

This executable generates queries that run on the TPC-H dataset, measures the
time needed to produce an `EXPLAIN` plan, and writes the raw timings to CSV.

## Installation

Create a virtual environment and install the package:

```console
python -m venv env
source env/bin/activate
python -m pip install -e '.[dev]'
```

All pathology benchmarks expect the relevant TPC-H tables to exist in the
configured database. Copy `config.example.yml` to `config.yml` and edit the
connection details. Only the section selected by `--database` is required.

## Usage

The general command shape is:

```console
pathologies PATHOLOGY_NAME \
  --database {duckdb,mysql,postgresql} \
  --config-path config.yml \
  --output-csv results.csv \
  BENCHMARK_OPTIONS
```

For example:

```console
pathologies cte-expansion \
  --database duckdb \
  --config-path config.yml \
  --output-csv cte-expansion.csv \
  --max-expansions 8
```

The available pathologies are
- `correlated-exists`
- `cte-expansion`
- `disjunctive-joins`
- `common-join`
- `constant-folding`

Run `pathologies PATHOLOGY_NAME --help` for benchmark-specific options. You can
also use `python -m pathologies` instead of the installed command.

By default, each query is measured three times with a 180-second per-run
timeout. Use `--num-runs`, `--timeout-seconds`, and `--stop-after-timeout` to
change this behavior. A timeout is written as the configured timeout in
milliseconds; errors are printed and are not written to the CSV.
