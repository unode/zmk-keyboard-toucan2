#!/usr/bin/env bash

# This script mainly implements a workaround to
# https://github.com/firecow/gitlab-ci-local/issues/1870

set -e

sudo chown root:root -R .gitlab-ci-local/cache/zmk-west-dependencies
USER_OWN="$(id -un):$(id -gn)"

(echo "Done reowning to root. Sleeping..." ; sleep 60 ; echo "Woke up, reowning to user..." ; sudo chown "$USER_OWN" -R .gitlab-ci-local/cache/zmk-west-dependencies) &

(sleep 2 ; gitlab-ci-local) &

wait
