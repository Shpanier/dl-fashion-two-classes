#!/usr/bin/env bash
# Runs once, while the Codespace is being created: the packages, then the two data sets.
# The data has a time limit, so a slow server never keeps the Codespace from opening:
# what is missing, the notebook downloads by itself.
start=$SECONDS
pip install --quiet --disable-pip-version-check --root-user-action=ignore -r requirements.txt
echo "packages: $((SECONDS - start)) seconds" | tee /tmp/setup_times

start=$SECONDS
timeout 120 python - <<'PY'
import torchvision.datasets as d
d.CIFAR10.url = "https://huggingface.co/datasets/MIT-OL-AI-D/cifar-10-python/resolve/main/cifar-10-python.tar.gz"
for data in (d.FashionMNIST, d.CIFAR10):
    data("./data", train=True, download=True)
PY
echo "data: exit code $?, $((SECONDS - start)) seconds" | tee -a /tmp/setup_times
rm -f data/cifar-10-python.tar.gz
exit 0
