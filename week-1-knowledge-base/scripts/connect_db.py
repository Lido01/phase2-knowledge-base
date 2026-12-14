"""Run the five knowledge-base analysis queries using local PostgreSQL settings."""

from pathlib import Path
import os
import re
import sys

import psycopg2
from dotenv import load_dotenv
from psycopg2 import Error as PsycopgError


PROJECT_ROOT = Path(__file__).resolve().parents[1]
QUERY_FILE = PROJECT_ROOT / "database" / "queries.sql"
ENV_FILE = PROJECT_ROOT / ".env"
QUERY_MARKER = re.compile(r"(?m)^-- QUERY: (.+)$")


def load_queries() -> list[tuple[str, str]]:
    """Return each labeled SQL query from the project's query file."""
    content = QUERY_FILE.read_text(encoding="utf-8")
    matches = list(QUERY_MARKER.finditer(content))
    if not matches:
        raise ValueError(f"No '-- QUERY: name' sections found in {QUERY_FILE}")

    queries = []
    for index, match in enumerate(matches):
        end = matches[index + 1].start() if index + 1 < len(matches) else len(content)
        statement = content[match.end() : end].strip()
        if not statement:
            raise ValueError(f"Query section '{match.group(1)}' is empty")
        queries.append((match.group(1), statement))
    return queries


def main() -> int:
    """Connect to PostgreSQL, run each analysis query, and print its rows."""
    load_dotenv(ENV_FILE)
    required = ("DB_NAME", "DB_USER", "DB_PASSWORD", "DB_HOST", "DB_PORT")
    missing = [key for key in required if not os.getenv(key)]
    if missing:
        print(
            f"Missing {', '.join(missing)} in {ENV_FILE}. "
            "Copy .env.example to .env and set your local database values.",
            file=sys.stderr,
        )
        return 2

    connection = None
    try:
        connection = psycopg2.connect(
            dbname=os.environ["DB_NAME"],
            user=os.environ["DB_USER"],
            password=os.environ["DB_PASSWORD"],
            host=os.environ["DB_HOST"],
            port=os.environ["DB_PORT"],
        )
        with connection.cursor() as cursor:
            for title, statement in load_queries():
                cursor.execute(statement)
                columns = [description.name for description in cursor.description]
                rows = cursor.fetchall()
                print(f"\n{title}")
                print(" | ".join(columns))
                print("-" * (len(" | ".join(columns))))
                for row in rows:
                    print(" | ".join(str(value) for value in row))
                if not rows:
                    print("(no rows)")
        return 0
    except (PsycopgError, OSError, ValueError) as error:
        print(f"Unable to run the database queries: {error}", file=sys.stderr)
        return 1
    finally:
        if connection is not None:
            connection.close()


if __name__ == "__main__":
    raise SystemExit(main())
