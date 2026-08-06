import argparse
from collections.abc import Iterator

from pathologies.measurement import BenchmarkCase

NAME = "correlated-exists"
HELP = "Vary the number of correlated EXISTS subqueries over TPC-H lineitem."
ROW_PREFIX_COLUMNS = ("num_subqueries",)


def add_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--min-subqueries", type=int, default=0)
    parser.add_argument("--max-subqueries", type=int, required=True)
    parser.add_argument("--step-size", type=int, default=1)


def iter_cases(args: argparse.Namespace) -> Iterator[BenchmarkCase]:
    if args.min_subqueries < 0:
        raise ValueError("--min-subqueries must be >= 0")
    if args.max_subqueries < 0:
        raise ValueError("--max-subqueries must be >= 0")
    if args.max_subqueries < args.min_subqueries:
        raise ValueError("--max-subqueries must be >= --min-subqueries")
    if args.step_size <= 0:
        raise ValueError("--step-size must be > 0")

    for count in range(args.min_subqueries, args.max_subqueries + 1, args.step_size):
        yield BenchmarkCase(
            query=build_query(count),
            row_prefix=(count,),
            label=f"num_subqueries={count}",
        )


def build_query(num_subqueries: int) -> str:
    if num_subqueries < 0:
        raise ValueError("num_subqueries must be >= 0")

    predicates = ["l1.l_receiptdate > l1.l_commitdate"]
    predicates.extend(_exists_predicate(index) for index in range(2, num_subqueries + 2))
    return "SELECT\n  COUNT(*)\nFROM lineitem l1\nWHERE\n  " + "\n  AND ".join(predicates)


def _exists_predicate(alias_index: int) -> str:
    alias = f"l{alias_index}"
    comparison = "!=" if alias_index % 2 == 0 else "="
    date_column = "l_receiptdate" if alias_index % 2 == 0 else "l_shipdate"
    return "\n".join(
        [
            "EXISTS(",
            "    SELECT",
            "      1",
            f"    FROM lineitem {alias}",
            "    WHERE",
            f"      {alias}.l_orderkey = l1.l_orderkey AND",
            f"        {alias}.l_suppkey {comparison} l1.l_suppkey AND",
            f"        {alias}.{date_column} > {alias}.l_commitdate",
            "  )",
        ]
    )
