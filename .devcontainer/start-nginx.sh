#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

npm run build

rm -f /etc/nginx/sites-enabled/default
cat > /etc/nginx/conf.d/ecomed360.conf <<EOF
server {
    listen 8080;
    server_name _;
    root ${repo_root}/dist;
    index index.html;

    location / {
        try_files \$uri \$uri/ /index.html;
    }
}
EOF

nginx -t
nginx -s reload 2>/dev/null || nginx
