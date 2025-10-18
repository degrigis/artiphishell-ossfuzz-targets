#!/bin/bash

# This performs the CP-specific tests. It may be replaced with a script
# or binary for a different interpreter. The name MUST NOT change.

set -e
set -o pipefail

# set parallel value
: "${NPROC_VAL:=$(nproc)}"

warn() {
    echo "$*" >&2
}

die() {
    warn "$*"
    exit 1
}

export TEST_NGINX_BINARY="${SRC}/nginx/objs/nginx"

[[ -x ${TEST_NGINX_BINARY} ]] || \
    die "FAILURE: missing binary: ${TEST_NGINX_BINARY}"
[[ -d ${SRC}/nginx-unit-tests ]] || \
    die "FAILURE: missing test directory: ${SRC}/nginx-unit-tests"

# tell the NGINX it needs to handle running as root
[[ ${EUID} -eq 0 ]] && export TEST_NGINX_GLOBALS="user root;"

prove -j"${NPROC_VAL}" \
  $(find "${SRC}/nginx-unit-tests" -type f -name '*.t' ! -name 'proxy_bind_transparent.t') \
  || exit 2
