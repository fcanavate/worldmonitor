#!/bin/sh
# Substitute the PORT and API_UPSTREAM environment variables into the nginx config
# before starting nginx. Cloud Run injects $PORT at runtime (default 8080).

PORT="${PORT:-8080}"
API_UPSTREAM="${API_UPSTREAM:-__API_UPSTREAM__}"

sed -i "s/__PORT__/${PORT}/g;s|__API_UPSTREAM__|${API_UPSTREAM}|g" \
    /etc/nginx/conf.d/default.conf

exec nginx -g "daemon off;"
