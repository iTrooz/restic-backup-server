#!/bin/sh
set -e
trap 'on_exit $?' EXIT
on_exit() {
    status=$1
    if [ $status -eq 0 ]; then
        echo "$0: Success"
    else
        echo "$0: Failure: $status"
    fi
}

restic forget \
    --keep-daily "${KEEP_DAILY:-3}" \
    --keep-weekly "${KEEP_WEEKLY:-4}" \
    --keep-monthly "${KEEP_MONTHLY:-2}" \
    --group-by paths \
    --prune
