import csv
import pathlib
from collections.abc import Iterable, Sequence
from dataclasses import dataclass
from typing import Any

from pathologies.query_execution import explain_query


@dataclass(frozen=True)
class BenchmarkCase:
    query: str
    row_prefix: Sequence[Any]
    label: str


def run_benchmark(
    *,
    database: str,
    config_path: pathlib.Path,
    output_csv: pathlib.Path,
    num_runs: int,
    timeout_seconds: int,
    row_prefix_columns: Sequence[str],
    cases: Iterable[BenchmarkCase],
    stop_after_timeout: bool = False,
    print_query: bool = False,
) -> None:
    if num_runs <= 0:
        raise ValueError("--num-runs must be > 0")
    if timeout_seconds <= 0:
        raise ValueError("--timeout-seconds must be > 0")

    output_csv.parent.mkdir(parents=True, exist_ok=True)
    with output_csv.open("w", newline="", encoding="utf-8") as csv_file:
        writer = csv.writer(csv_file)
        writer.writerow([*row_prefix_columns, "explain_time_ms"])
        csv_file.flush()

        for case in cases:
            print(f"Measuring explain time for {case.label} on_db={database}", flush=True)
            if print_query:
                print(case.query, flush=True)
            did_timeout = False
            for _ in range(num_runs):
                result = explain_query(database, config_path, case.query, timeout_seconds)
                did_timeout = result["status"] == "timeout"
                error = result.get("error")

                if error is None:
                    writer.writerow([*case.row_prefix, result.get("execution_time_ms")])
                    csv_file.flush()

                if did_timeout:
                    print(
                        f"Timeout for {case.label} on_db={database}; "
                        "skipping remaining iterations",
                        flush=True,
                    )
                    break
                if error is not None:
                    print(f"Error: {error}", flush=True)
                    break

            if stop_after_timeout and did_timeout:
                print(
                    f"Stopping benchmark after timeout for {case.label} on_db={database}",
                    flush=True,
                )
                break
