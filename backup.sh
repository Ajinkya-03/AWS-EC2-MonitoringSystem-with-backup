#!/bin/bash
set -euo pipefail
tar -czf /tmp/logs.tar.gz -C /var/log nginx
aws s3 cp /tmp/logs.tar.gz s3://YOUR-BUCKET/logs-$(date +%F-%H%M).tar.gz
