#!/usr/bin/env python3

import json
import sys

import yaml


def patch(defaults, versions):
    controllers = defaults["controllers"]
    for name, version in versions.items():
        if name not in controllers:
            raise KeyError(f"unknown controller: {name}")
        controllers[name]["version"] = version
    return defaults


def main():
    defaults_path, versions_path = sys.argv[1], sys.argv[2]
    with open(defaults_path, encoding="utf-8") as f:
        defaults = yaml.safe_load(f)
    with open(versions_path, encoding="utf-8") as f:
        versions = json.load(f)
    patch(defaults, versions)
    with open(defaults_path, "w", encoding="utf-8") as f:
        yaml.safe_dump(defaults, f, sort_keys=False)


if __name__ == "__main__":
    main()
