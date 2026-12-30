#!/bin/bash
# usage: run.sh image name index-suffix-free ES must be on localhost:9200
set -u; cd "$(dirname "$0")"; IMG=$1; N=$2
MSG=$(python3 -c "print('connection to database refused, retrying; '*28+'END')")
sed "s/elastalert_status/elastalert_$N/" config.yaml > /tmp/$N.yaml
curl -s -XPOST 'localhost:9200/logs-e2e/_doc?refresh=true' -H 'Content-Type: application/json' -d "{\"@timestamp\":\"$(date -u +%Y-%m-%dT%H:%M:%SZ)\",\"message\":\"$MSG\"}"; echo
python3 smtpd.py /tmp/$N.eml > /tmp/$N.smtpd 2>&1 & P=$!
sleep 2
docker run -d --name $N --network host -v /tmp/$N.yaml:/opt/elastalert/config.yaml -v $PWD/rules:/opt/elastalert/rules $IMG --verbose >/dev/null
sleep 45; docker logs $N 2>&1 | cut -c1-300 | tail -40; docker stop $N >/dev/null; kill $P; echo "--- smtpd"; cat /tmp/$N.smtpd
