#!/usr/bin/env bash
# Runs while the Codespace is being created: the packages.
set -e
start=$SECONDS
pip install --quiet --disable-pip-version-check --root-user-action=ignore -r requirements.txt
echo "packages: $((SECONDS - start)) seconds" | tee /tmp/setup_times
