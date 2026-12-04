#!/usr/bin/env python3

import json
import sys

import _gojsonnet


def main():
    rows = json.loads(_gojsonnet.evaluate_file(sys.argv[1]))
    sys.stdout.write(rows)


if __name__ == "__main__":
    main()
