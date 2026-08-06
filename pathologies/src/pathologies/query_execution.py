import argparse
import json
import pathlib
import subprocess
import sys
import time
from collections.abc import Callable
from typing import Any

from pathologies.connections import (
    Config,
    connect_to_duckdb,
    connect_to_mysql,
    connect_to_postgresql,
    load_config,
)

DATABASES = ("duckdb", "postgresql", "mysql")
ConnectionFactory = Callable[[Config], Any]

_CONNECTION_FACTORY: dict[str, ConnectionFactory] = {
    "duckdb": connect_to_duckdb,
    "postgresql": connect_to_postgresql,
    "mysql": connect_to_mysql,
}


def explain_query(
    database: str,
    config_path: pathlib.Path,
    query: str,
    timeout_seconds: int,
) -> dict[str, Any]:
    """Measure EXPLAIN in an isolated subprocess with a hard timeout."""
    command = [
        sys.executable,
        "-m",
        "pathologies.query_execution",
        database,
        str(config_path.resolve()),
        query,
    ]
    try:
        completed = subprocess.run(
            command,
            capture_output=True,
            text=True,
            timeout=timeout_seconds,
            check=False,
        )
    except subprocess.TimeoutExpired:
        return _result(database, "timeout", timeout_seconds * 1000.0)
    except OSError as error:
        return _result(database, "error", error=f"Failed to start subprocess: {error}")

    if completed.returncode != 0:
        error = completed.stderr.strip() or f"Subprocess exited with {completed.returncode}"
        return _result(database, "error", error=error)

    try:
        return json.loads(completed.stdout)
    except json.JSONDecodeError as error:
        return _result(database, "error", error=f"Invalid subprocess response: {error}")


def _measure_explain(database: str, config_path: pathlib.Path, query: str) -> dict[str, Any]:
    try:
        config = load_config(config_path)
        connection = _CONNECTION_FACTORY[database](config)
        try:
            cursor = connection.cursor()
            try:
                start = time.perf_counter()
                cursor.execute(f"EXPLAIN {query}")
                cursor.fetchall()
                elapsed_ms = (time.perf_counter() - start) * 1000
            finally:
                cursor.close()
        finally:
            connection.close()
        return _result(database, "completed", elapsed_ms)
    except Exception as error:
        return _result(database, "error", error=str(error))


def _result(
    database: str,
    status: str,
    execution_time_ms: float | None = None,
    error: str | None = None,
) -> dict[str, Any]:
    return {
        "status": status,
        "execution_time_ms": execution_time_ms,
        "error": error,
        "database": database,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Internal EXPLAIN subprocess")
    parser.add_argument("database", choices=DATABASES)
    parser.add_argument("config_path", type=pathlib.Path)
    parser.add_argument("query")
    args = parser.parse_args()
    print(json.dumps(_measure_explain(args.database, args.config_path, args.query)))


if __name__ == "__main__":
    main()
