# intranet-portal

Deployment scripts for the internal portal.

    cp .env.example .env
    ./deploy.sh

## Backups

Nightly backups of the portal uploads are synced to S3 (eu-west-3) by `backup.sh`,
run from cron on the deploy host:

    30 2 * * * cd /opt/intranet-portal && ./backup.sh
