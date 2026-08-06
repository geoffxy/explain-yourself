import argparse
from collections.abc import Iterator

from pathologies.measurement import BenchmarkCase

NAME = "disjunctive-joins"
HELP = "Vary the number of partsupp aliases in a cycle of disjunctive joins."
ROW_PREFIX_COLUMNS = ("num_tables",)


def add_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--min-tables", type=int, default=2)
    parser.add_argument("--max-tables", type=int, required=True)
    parser.add_argument("--step-size", type=int, default=1)


def iter_cases(args: argparse.Namespace) -> Iterator[BenchmarkCase]:
    if args.min_tables < 2:
        raise ValueError("--min-tables must be >= 2")
    if args.max_tables < 2:
        raise ValueError("--max-tables must be >= 2")
    if args.max_tables < args.min_tables:
        raise ValueError("--max-tables must be >= --min-tables")
    if args.step_size <= 0:
        raise ValueError("--step-size must be > 0")

    for num_tables in range(args.min_tables, args.max_tables + 1, args.step_size):
        yield BenchmarkCase(
            query=build_query(num_tables),
            row_prefix=(num_tables,),
            label=f"num_tables={num_tables}",
        )


def build_query(num_tables: int) -> str:
    if num_tables < 2:
        raise ValueError("num_tables must be >= 2")

    aliases = tuple(chr(ord("a") + index) for index in range(num_tables))
    edges = list(zip(aliases, aliases[1:], strict=False))
    if len(aliases) > 2:
        edges.append((aliases[-1], aliases[0]))
    predicates = [_disjunctive_join(left, right) for left, right in edges]
    quantity_terms = [f"{alias}.ps_availqty > 100" for alias in aliases[::2]]
    predicates.append("(\n    " + " OR ".join(quantity_terms) + "\n  )")
    from_clause = ", ".join(f"partsupp {alias}" for alias in aliases)
    return "SELECT\n  COUNT(*)\nFROM " + from_clause + "\nWHERE\n  " + "\n  AND ".join(predicates)


def _disjunctive_join(left: str, right: str) -> str:
    return (
        "(\n"
        f"    {left}.ps_partkey = {right}.ps_partkey OR "
        f"{left}.ps_suppkey = {right}.ps_suppkey\n"
        "  )"
    )
