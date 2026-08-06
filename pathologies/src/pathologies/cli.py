import argparse
import pathlib
from collections.abc import Callable, Iterable
from dataclasses import dataclass

from pathologies import (
    common_join,
    constant_folding,
    correlated_exists,
    cte_expansion,
    disjunctive_joins,
)
from pathologies.measurement import BenchmarkCase, run_benchmark
from pathologies.query_execution import DATABASES


@dataclass(frozen=True)
class Microbenchmark:
    name: str
    help: str
    row_prefix_columns: tuple[str, ...]
    add_arguments: Callable[[argparse.ArgumentParser], None]
    iter_cases: Callable[[argparse.Namespace], Iterable[BenchmarkCase]]


_BENCHMARK_MODULES = (
    constant_folding,
    disjunctive_joins,
    correlated_exists,
    cte_expansion,
    common_join,
)
_BENCHMARKS = tuple(
    Microbenchmark(
        name=module.NAME,
        help=module.HELP,
        row_prefix_columns=module.ROW_PREFIX_COLUMNS,
        add_arguments=module.add_arguments,
        iter_cases=module.iter_cases,
    )
    for module in _BENCHMARK_MODULES
)


def _add_common_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--database", required=True, choices=DATABASES)
    parser.add_argument("--config-path", required=True, type=pathlib.Path)
    parser.add_argument("--output-csv", required=True, type=pathlib.Path)
    parser.add_argument("-k", "--num-runs", type=int, default=3)
    parser.add_argument("--timeout-seconds", type=int, default=180)
    parser.add_argument("--stop-after-timeout", action="store_true")
    parser.add_argument(
        "--print-query",
        action="store_true",
        help="Print each generated query before measuring its planning time.",
    )


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description="Run query-planning pathology microbenchmarks and write raw timings."
    )
    common_parser = argparse.ArgumentParser(add_help=False)
    _add_common_arguments(common_parser)
    subparsers = parser.add_subparsers(dest="benchmark", required=True)

    for benchmark in _BENCHMARKS:
        subparser = subparsers.add_parser(
            benchmark.name, help=benchmark.help, parents=[common_parser]
        )
        benchmark.add_arguments(subparser)
        subparser.set_defaults(
            iter_cases=benchmark.iter_cases,
            row_prefix_columns=benchmark.row_prefix_columns,
        )
    return parser


def main() -> None:
    args = build_parser().parse_args()
    run_benchmark(
        database=args.database,
        config_path=args.config_path,
        output_csv=args.output_csv,
        num_runs=args.num_runs,
        timeout_seconds=args.timeout_seconds,
        row_prefix_columns=args.row_prefix_columns,
        cases=args.iter_cases(args),
        stop_after_timeout=args.stop_after_timeout,
        print_query=args.print_query,
    )
