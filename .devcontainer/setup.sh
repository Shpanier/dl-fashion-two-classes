#!/usr/bin/env bash
# Runs once, while the Codespace is being created: the packages, then the two data sets.
set -e
start=$SECONDS
pip install --quiet --disable-pip-version-check --root-user-action=ignore -r requirements.txt
echo "packages: $((SECONDS - start)) seconds"
start=$SECONDS
python - <<'PY' || echo "the data was not downloaded now; the notebook will download it"
import torchvision.datasets as d
for data in (d.FashionMNIST, d.CIFAR10):
    for train in (True, False):
        data("./data", train=train, download=True)
PY
echo "data: $((SECONDS - start)) seconds"
