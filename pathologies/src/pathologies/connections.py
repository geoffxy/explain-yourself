import pathlib
from importlib import import_module
from typing import Any

import yaml

Config = dict[str, Any]


def load_config(config_path: pathlib.Path) -> Config:
    """Load database connection settings from a YAML file."""
    with config_path.open(encoding="utf-8") as config_file:
        config = yaml.safe_load(config_file)
    if not isinstance(config, dict):
        raise ValueError(f"Expected a mapping in {config_path}")
    return config


def connect_to_duckdb(config: Config) -> Any:
    duckdb = import_module("duckdb")
    settings = config["duckdb"]["connection"]
    connection = duckdb.connect(settings["file"], read_only=True)
    if "threads" in settings:
        connection.execute(f"SET threads = {int(settings['threads'])}")
    if "memory_limit" in settings:
        connection.execute("SET memory_limit = ?", [str(settings["memory_limit"])])
    return connection


def connect_to_postgresql(config: Config) -> Any:
    psycopg = import_module("psycopg")
    settings = config["postgresql"]["connection"]
    connection = psycopg.connect(
        host=settings.get("host", settings.get("server", "localhost")),
        port=int(settings.get("port", 5432)),
        user=settings["user"],
        password=settings["password"],
        dbname=settings["database"],
    )

    schema = settings.get("schema")
    if schema:
        sql = import_module("psycopg.sql")
        with connection.cursor() as cursor:
            cursor.execute(sql.SQL("SET search_path TO {}, public").format(sql.Identifier(schema)))
    return connection


def connect_to_mysql(config: Config) -> Any:
    pymysql = import_module("pymysql")
    settings = config["mysql"]["connection"]
    return pymysql.connect(
        host=settings.get("host", settings.get("server", "localhost")),
        port=int(settings.get("port", 3306)),
        user=settings["user"],
        password=settings["password"],
        database=settings["database"],
        charset=settings.get("charset", "utf8mb4"),
    )
