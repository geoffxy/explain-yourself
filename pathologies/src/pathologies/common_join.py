import argparse
from collections.abc import Iterator
from typing import cast

from pathologies.measurement import BenchmarkCase

NAME = "common-join"
HELP = "Vary repeated copies of the same lineitem self-join scalar subquery."
ROW_PREFIX_COLUMNS = ("num_tables", "num_repeats")


def add_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--min-tables", type=int, default=2)
    parser.add_argument("--max-tables", type=int)
    parser.add_argument("--table-step-size", type=int, default=1)
    parser.add_argument("--num-tables", type=int)
    parser.add_argument("--min-repeats", type=int, default=1)
    parser.add_argument("--max-repeats", type=int)
    parser.add_argument("--repeat-step-size", type=int, default=1)
    parser.add_argument("--num-repeats", type=int)


def iter_cases(args: argparse.Namespace) -> Iterator[BenchmarkCase]:
    num_tables = args.num_tables
    num_repeats = args.num_repeats
    if num_tables is not None and num_repeats is not None:
        raise ValueError("set only one of --num-tables or --num-repeats")
    if num_tables is None and num_repeats is None:
        raise ValueError("set exactly one of --num-tables or --num-repeats")

    if num_tables is None:
        table_counts = _table_counts(args)
        repeat_counts = (cast(int, num_repeats),)
    else:
        table_counts = (cast(int, num_tables),)
        repeat_counts = _repeat_counts(args)

    for table_count in table_counts:
        for repeat_count in repeat_counts:
            yield BenchmarkCase(
                query=build_query(table_count, repeat_count),
                row_prefix=(table_count, repeat_count),
                label=f"num_tables={table_count} num_repeats={repeat_count}",
            )


def _table_counts(args: argparse.Namespace) -> range:
    if args.min_tables < 2:
        raise ValueError("--min-tables must be >= 2")
    if args.max_tables is None:
        raise ValueError("--max-tables is required when varying table count")
    if args.max_tables < 2:
        raise ValueError("--max-tables must be >= 2")
    if args.max_tables < args.min_tables:
        raise ValueError("--max-tables must be >= --min-tables")
    if args.table_step_size <= 0:
        raise ValueError("--table-step-size must be > 0")
    return range(args.min_tables, args.max_tables + 1, args.table_step_size)


def _repeat_counts(args: argparse.Namespace) -> range:
    if args.min_repeats < 1:
        raise ValueError("--min-repeats must be >= 1")
    if args.max_repeats is None:
        raise ValueError("--max-repeats is required when varying repeat count")
    if args.max_repeats < 1:
        raise ValueError("--max-repeats must be >= 1")
    if args.max_repeats < args.min_repeats:
        raise ValueError("--max-repeats must be >= --min-repeats")
    if args.repeat_step_size <= 0:
        raise ValueError("--repeat-step-size must be > 0")
    return range(args.min_repeats, args.max_repeats + 1, args.repeat_step_size)


def build_query(num_tables: int, num_repeats: int) -> str:
    if num_tables < 2:
        raise ValueError("num_tables must be >= 2")
    if num_repeats < 1:
        raise ValueError("num_repeats must be >= 1")
    expression = _scalar_join_count_subquery(num_tables)
    return "SELECT\n  " + " +\n  ".join([expression] * num_repeats) + "\nAS total;"


def _scalar_join_count_subquery(num_tables: int) -> str:
    aliases = tuple(f"l{index}" for index in range(1, num_tables + 1))
    from_clause = ", ".join(f"lineitem {alias}" for alias in aliases)
    predicates = [
        f"{left}.l_orderkey = {right}.l_orderkey"
        for left, right in zip(aliases, aliases[1:], strict=False)
    ]
    return (
        "(\n"
        "    SELECT COUNT(*)\n"
        f"    FROM {from_clause}\n"
        "    WHERE\n"
        "      " + "\n      AND ".join(predicates) + "\n  )"
    )
