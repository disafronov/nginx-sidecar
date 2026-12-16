#!/usr/bin/env bash

set -e

# IPv6 is disabled by default. Install our own version of the nginx entrypoint
# script, which normalizes the listen section of the server snippet: it enables
# deferred accept where no options are set and never adds an IPv6 socket, so
# explicit IPv6 configuration from a custom template is preserved.
# nginx.conf doesn't support environment variables, but this script needs no
# substitutions: it matches listen directives independently of their port.
cp \
  /usr/local/etc/nginx/10-listen-on-ipv6-by-default.sh.template \
  /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh

chmod a+x /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
