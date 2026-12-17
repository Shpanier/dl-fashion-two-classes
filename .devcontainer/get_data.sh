#!/usr/bin/env bash
# Runs after the Codespace opened, in the background: the two data sets. Nothing waits for it.
# It downloads to data_tmp and moves only finished folders to data, so a cell that runs meanwhile
# never sees half a file. If it does not finish, the notebook downloads the data by itself.
start=$SECONDS
mkdir -p data
get() {  # class name in torchvision, folder it creates
  if [ -e "data/$2" ]; then return; fi
  if timeout 600 python -c "
import torchvision.datasets as d
for train in (True, False):
    d.$1('./data_tmp', train=train, download=True)
" > /dev/null 2>&1; then
    if [ ! -e "data/$2" ]; then mv "data_tmp/$2" data/; fi
    echo "$1: ready after $((SECONDS - start)) seconds" >> /tmp/setup_times
  else
    echo "$1: not finished after $((SECONDS - start)) seconds" >> /tmp/setup_times
  fi
}
get FashionMNIST FashionMNIST
get CIFAR10 cifar-10-batches-py
rm -f data_tmp/cifar-10-python.tar.gz
