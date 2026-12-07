#!/bin/bash

echo Uploading repo to s3://$AWS_S3_BUCKET
set -x

OPTS=''
if ! [ -t 0 ]; then
  OPTS='--no-progress'
fi

aws "$@" s3 sync ${OPTS} --exclude .DS_Store repo/ s3://${AWS_S3_BUCKET}/
