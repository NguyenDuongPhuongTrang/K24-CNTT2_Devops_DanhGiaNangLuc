#!/bin/sh
# Mục 4.1.2 – chạy trang tĩnh bằng image nginx có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.

#!/usr/bin/env bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

docker rm -f web-tinh 2>/dev/null || true

docker run -d \
  --name web-tinh \
  --restart unless-stopped \
  -p 8083:80 \
  -v "$SCRIPT_DIR/site:/usr/share/nginx/html:ro" \
  nginx:1.26-alpine

echo "Nginx is running at http://localhost:8083"