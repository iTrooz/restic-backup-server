#!/bin/sh
set -xe
echo "$CRON_SCHEDULE /scripts/make-backup.sh && /scripts/restic-forget.sh" > /var/spool/cron/crontabs/root

exec tini -- crond -f -d 8
