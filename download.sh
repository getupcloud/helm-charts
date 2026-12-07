#!/bin/bash

echo Downloading repo from s3://$AWS_S3_BUCKET
set -x

OPTS=''
if ! [ -t 0 ]; then
  OPTS='--no-progress'
fi

aws "$@" s3 sync ${OPTS} s3://${AWS_S3_BUCKET}/ repo/
