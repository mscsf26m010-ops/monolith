#!/bin/sh
set -e
for m in users orders; do
  sh app/$m.sh | grep -q "$m" || { echo "$m test FAILED"; exit 1; }
  echo "$m test passed"
done
