#!/bin/sh

set -euo pipefail

if [ -e /backup/pre-backup.sh ]; then
	/backup/pre-backup.sh
fi

_EXCLUDE_ARG=
if [ -e /backup/exclude ]; then
	_EXCLUDE_ARG=--exclude-file=/backup/exclude
fi

/entrypoint.sh backup --no-scan --files-from=/backup/include $_EXCLUDE_ARG
