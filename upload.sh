#!/bin/bash

echo Uploading repo to s3://$AWS_S3_BUCKET
set -x
aws "$@" s3 sync --exclude .DS_Store repo/ s3://${AWS_S3_BUCKET}/
