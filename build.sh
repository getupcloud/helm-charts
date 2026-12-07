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
