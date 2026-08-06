import argparse
from collections.abc import Iterator

from pathologies.measurement import BenchmarkCase

NAME = "constant-folding"
HELP = "Vary database-specific constant folding expressions in predicates or SELECT lists."
ROW_PREFIX_COLUMNS = ("num_terms", "constant_mode")
DUCKDB_REPEAT_COUNT = 1_500_000_000


def add_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--min-terms", type=int, default=1)
    parser.add_argument("--max-terms", type=int, required=True)
    parser.add_argument("--step-size", type=int, default=1)
    parser.add_argument(
        "--constant-mode",
        choices=("planning", "execution"),
        default="planning",
        help="Put constants in a predicate comparator or only in the SELECT list.",
    )


def iter_cases(args: argparse.Namespace) -> Iterator[BenchmarkCase]:
    if args.min_terms < 1:
        raise ValueError("--min-terms must be >= 1")
    if args.max_terms < 1:
        raise ValueError("--max-terms must be >= 1")
    if args.max_terms < args.min_terms:
        raise ValueError("--max-terms must be >= --min-terms")
    if args.step_size <= 0:
        raise ValueError("--step-size must be > 0")

    for num_terms in range(args.min_terms, args.max_terms + 1, args.step_size):
        query = build_query(num_terms, database=args.database, constant_mode=args.constant_mode)
        yield BenchmarkCase(
            query=query,
            row_prefix=(num_terms, args.constant_mode),
            label=f"num_terms={num_terms} constant_mode={args.constant_mode}",
        )


def build_query(num_terms: int, *, database: str, constant_mode: str = "planning") -> str:
    if num_terms < 1:
        raise ValueError("num_terms must be >= 1")
    if constant_mode not in ("planning", "execution"):
        raise ValueError("constant_mode must be planning or execution")
    if database not in ("duckdb", "mysql", "postgresql"):
        raise ValueError(f"unsupported database for constant_folding: {database}")

    if database == "duckdb":
        expressions = [_duckdb_sha256_expression(index) for index in range(num_terms)]
        if constant_mode == "execution":
            select_items = [
                f"  {expression} AS constant_{index + 1}"
                for index, expression in enumerate(expressions)
            ]
            return "SELECT\n" + ",\n".join(select_items) + ";"
        predicates = [f"{expression} <> ''" for expression in expressions]
        return "SELECT\n  COUNT(*)\nFROM lineitem\nWHERE\n  " + "\n  AND ".join(predicates) + ";"

    expression = "\n      + ".join(_constant_expression(database) for _ in range(num_terms))
    if constant_mode == "execution":
        return f"SELECT\n  {expression} AS folded_constant;"
    return f"SELECT COUNT(*)\nFROM part\nWHERE p_partkey =\n      {expression};"


def _constant_expression(database: str) -> str:
    if database == "postgresql":
        return "ascii(md5(repeat('a', 30000000)))"
    return "ASCII(SHA2(REPEAT('a', 30000000), 512))"


def _duckdb_sha256_expression(index: int) -> str:
    value = chr(ord("a") + (index % 26))
    return f"SHA256(REPEAT('{value}', {DUCKDB_REPEAT_COUNT}))"
