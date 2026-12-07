#!/bin/bash

echo Downloading repo from s3://$AWS_S3_BUCKET
set -x
aws "$@" s3 sync s3://${AWS_S3_BUCKET}/ repo/
