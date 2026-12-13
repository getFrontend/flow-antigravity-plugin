"""Offline credit budget calculator for Google Flow batch runs.

Usage:
  python budget.py <cap> <committed> <available> <quote1> [<quote2> ...]

Exit codes:
  0  Planned quotes fit within both task cap and available balance (FITS)
  1  Planned quotes exceed either task cap or available balance (OVER)
  2  Invalid arguments
"""
import argparse


def nonneg_int(value: str) -> int:
    if not value.isascii() or not value.isdecimal():
        raise argparse.ArgumentTypeError("Expected a non-negative integer credit amount")
    return int(value)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("cap", "committed", "available"):
        parser.add_argument(name, type=nonneg_int)
    parser.add_argument("quotes", nargs="+", type=nonneg_int)
    args = parser.parse_args()

    pending = sum(args.quotes)
    cap_left = args.cap - args.committed - pending
    balance_left = args.available - pending
    fits = min(cap_left, balance_left) >= 0

    status = "FITS" if fits else "OVER"
    print(f"{status} planned={pending} cap_left={cap_left} balance_left={balance_left}")
    return 0 if fits else 1


if __name__ == "__main__":
    raise SystemExit(main())
