#!/bin/bash
# 保活脚本 - 每5分钟检查一次服务
while true; do
    if ! pgrep -f "python3.*http.server" > /dev/null; then
        echo "HTTP服务挂了，重启..."
        cd /workspace/xiaohongshu-generator && python3 -m http.server 8080 > /tmp/httpd.log 2>&1 &
    fi
    if ! pgrep -f "cloudflared tunnel" > /dev/null; then
        echo "隧道挂了，重启..."
        cloudflared tunnel --url http://localhost:8080 > /tmp/cf_tunnel.log 2>&1 &
    fi
    sleep 300
done
