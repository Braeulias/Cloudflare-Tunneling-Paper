#!/bin/sh
set -eu
cd "$(dirname "$0")"
docker compose --profile online up -d
id=$(docker compose --profile online ps -q cloudflared)
since=$(docker inspect -f '{{.State.StartedAt}}' "$id")
for i in $(seq 1 45); do
  url=$(docker logs --since "$since" "$id" 2>&1 |
    grep -Eo 'https://[a-z0-9-]+\.trycloudflare\.com' | tail -1)
  if [ -n "$url" ] && curl -fs --max-time 5 "$url/" | cmp -s website/index.html -; then
    printf 'Verified HTML at %s\n' "$url"
    exit 0
  fi
  sleep 2
done
echo 'Verification failed. Run ./stop.sh to end sharing.' >&2
exit 1
