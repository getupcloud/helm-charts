#!/bin/bash


mkdir -p repo/getupcloud
echo Creating charts: repo/getupcloud
helm package -d repo/getupcloud charts/*

echo Creating index: repo/getupcloud
helm repo index repo/getupcloud
cp index.html repo/

echo Creating index: repo/karpenter
helm repo index repo/karpenter
cp index.html repo/

echo Checksuming...
find repo/ -type f | grep -v ^repo/CHECKSUM.txt | xargs -l sha512sum > repo/CHECKSUM.txt
