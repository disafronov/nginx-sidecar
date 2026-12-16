#!/usr/bin/env bash

set -e

# IPv6 is disabled by default. Install our own version of the nginx entrypoint
# script, which normalizes the listen section of the server snippet: it drops
# IPv6 listen sockets and enables deferred accept where no options are set.
# nginx.conf doesn't support environment variables, but this script needs no
# substitutions: it matches listen directives independently of their port.
cp \
  /usr/local/etc/nginx/10-listen-on-ipv6-by-default.sh.template \
  /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh

chmod a+x /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
