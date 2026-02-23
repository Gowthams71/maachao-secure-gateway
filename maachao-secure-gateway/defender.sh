#!/bin/bash

LOG_FILE="/var/log/nginx/access.log"
THRESHOLD=3
WHITELIST=("127.0.0.1" "::1")

abusive_ips=$(awk '$9 == 429 {print $1}' "$LOG_FILE" | sort | uniq -c | awk -v t=$THRESHOLD '$1 > t {print $2}')

for ip in $abusive_ips; do
  [[ " ${WHITELIST[@]} " =~ " ${ip} " ]] && continue
  ufw status | grep -qw "$ip" && continue
  logger "Defender: Blocking $ip"
  ufw deny from "$ip"
done