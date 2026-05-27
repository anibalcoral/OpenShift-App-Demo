#!/bin/bash
ROUTE=$(oc get route aplicacao-web -n aplicacao-web -o jsonpath='{.spec.host}')

echo "Rota: http://${ROUTE}"
echo "Pressione Ctrl+C para parar"
echo "----------------------------"

while true; do
  POD=$(curl -s "http://${ROUTE}" | grep -oP '(?<=class="pod-name">)[^<]+')
  echo "$(date '+%H:%M:%S') | POD: ${POD}"
  sleep 1
done
