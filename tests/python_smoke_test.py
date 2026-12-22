"""Minimal runtime check for the executor's pinned Python environment."""

import math
import sys


def main() -> None:
    assert sys.version_info[:3] == (3, 13, 18), sys.version
    assert math.isclose(math.sqrt(2.0) ** 2, 2.0, rel_tol=1e-14)
    print(f"Python {sys.version.split()[0]} smoke test: PASS")


if __name__ == "__main__":
    main()
