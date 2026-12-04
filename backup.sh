#!/bin/sh
set -e
. ./.env
export AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_DEFAULT_REGION
aws s3 sync /srv/portal/uploads "s3://$BACKUP_BUCKET/uploads/" --delete --only-show-errors
