#!/bin/bash

echo Testing local git repo sanity

if [ "$(git diff --stat)" != '' ]; then
  git diff --stat
  echo
  echo Please, commit first
  exit 1
fi

if git status charts | grep /templates/; then
  echo
  echo Remove stale files from templates dir
  exit 1
fi

[ -e .env ] && . .env
if [ -t 0 ] && [ ${#AWS_PROFILE} -eq 0 ]; then
  read -p "AWS profile name: " export AWS_PROFILE
elif [ ${#AWS_ACCESS_KEY_ID} -eq 0 ] && [ ${#AWS_SECRET_ACCESS_KEY} -eq 0 ]; then
  echo 'Missing AWS credentials'
  exit 2 #read -p "AWS profile name: " AWS_PROFILE
fi
