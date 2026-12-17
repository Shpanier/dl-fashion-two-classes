#!/usr/bin/env bash
# Runs after the Codespace opened, in the background: the two data sets. Nothing waits for it.
# It downloads to data_tmp and moves the finished folders to data, so a cell that runs meanwhile
# never sees half a file. If it does not finish, the notebook downloads the data by itself.
start=$SECONDS
for name in FashionMNIST CIFAR10; do
  timeout 600 python -c "
import torchvision.datasets as d
for train in (True, False):
    d.$name('./data_tmp', train=train, download=True)
" > /dev/null 2>&1 && echo "$name: ready after $((SECONDS - start)) seconds" >> /tmp/setup_times
  mkdir -p data
  for folder in FashionMNIST cifar-10-batches-py; do
    if [ -e "data_tmp/$folder" ] && [ ! -e "data/$folder" ]; then mv "data_tmp/$folder" data/; fi
  done
done
rm -f data_tmp/cifar-10-python.tar.gz
