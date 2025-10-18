#!/bin/bash

# This performs the CP-specific tests. It may be replaced with a script
# or binary for a different interpreter. The name MUST NOT change.

set -e
set -o pipefail

# set parallel value
: "${NPROC_VAL:=$(nproc)}"

#
# Build
#

# setup CP base binary build

: "${CP_BASE_CFLAGS:="\
    -O0 \
    -g \
"}"
: "${CP_BASE_CXXFLAGS:="\
    -O1 \
    -stdlib=libc++ \
"}"
: "${CP_BASE_LDFLAGS:=""}"
: "${CP_BASE_LIBS:=""}"

export CFLAGS="${CP_BASE_CFLAGS}"
export CXXFLAGS="${CP_BASE_CXXFLAGS}"
export LDFLAGS="${CP_BASE_LDFLAGS}"
export LIBS="${CP_BASE_LIBS}"

cd ${SRC}/nginx
./auto/configure \
    --with-cc-opt="${CFLAGS}" \
    --with-ld-opt="${LDFLAGS} ${LIBS}"\
    --conf-path=/usr/local/nginx/conf/nginx.conf \
    --pid-path=/usr/local/nginx/nginx.pid \
    --with-mail \
    --with-http_ssl_module \
    --with-http_realip_module \
    --with-http_addition_module \
    --with-http_sub_module \
    --with-http_dav_module \
    --with-http_flv_module \
    --with-http_mp4_module \
    --with-http_gunzip_module \
    --with-http_gzip_static_module \
    --with-http_auth_request_module \
    --with-http_random_index_module \
    --with-http_secure_link_module \
    --with-http_degradation_module \
    --with-http_stub_status_module \
    --with-http_slice_module \
    --with-stream \
    --with-pcre \
    --with-debug

make -j"${NPROC_VAL}"

#
# Test
#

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
