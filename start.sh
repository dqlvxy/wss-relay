#!/bin/sh
PORT=${PORT:-10000}
sed -i "s/\"port\": 10000/\"port\": ${PORT}/" /etc/xray/config.json
echo "listening on ${PORT}"
exec xray run -c /etc/xray/config.json
