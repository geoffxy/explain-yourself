import argparse
from collections.abc import Iterator

from pathologies.measurement import BenchmarkCase

NAME = "cte-expansion"
HELP = "Vary the number of self-joining CTE expansions over TPC-H region."
ROW_PREFIX_COLUMNS = ("num_expansion_ctes",)


def add_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--min-expansions", type=int, default=0)
    parser.add_argument("--max-expansions", type=int, required=True)
    parser.add_argument("--step-size", type=int, default=1)


def iter_cases(args: argparse.Namespace) -> Iterator[BenchmarkCase]:
    if args.min_expansions < 0:
        raise ValueError("--min-expansions must be >= 0")
    if args.max_expansions < 0:
        raise ValueError("--max-expansions must be >= 0")
    if args.max_expansions < args.min_expansions:
        raise ValueError("--max-expansions must be >= --min-expansions")
    if args.step_size <= 0:
        raise ValueError("--step-size must be > 0")

    for count in range(args.min_expansions, args.max_expansions + 1, args.step_size):
        yield BenchmarkCase(
            query=build_query(count),
            row_prefix=(count,),
            label=f"num_expansion_ctes={count}",
        )


def build_query(num_expansion_ctes: int) -> str:
    if num_expansion_ctes < 0:
        raise ValueError("num_expansion_ctes must be >= 0")

    ctes = ["v AS (SELECT r.r_regionkey AS rk FROM region r WHERE r_regionkey = 0)"]
    for index in range(2, num_expansion_ctes + 2):
        source = "v" if index == 2 else f"v{index - 1}"
        ctes.append(
            f"v{index} AS (SELECT i1.rk FROM {source} i1 JOIN {source} i2 " "ON i1.rk = i2.rk)"
        )

    last_cte = "v" if num_expansion_ctes == 0 else f"v{num_expansion_ctes + 1}"
    return "WITH\n  " + ",\n  ".join(ctes) + f"\nSELECT * FROM {last_cte};"
