#!/usr/bin/env bash
# SELF-TEST job — bawaan compute-runner.
# Ganti isi file ini dengan pekerjaanmu sendiri; hasil (file ini + folder out/)
# akan di-commit balik oleh workflow sebagai "compute result".
set -u

echo "=== compute-runner self-test ==="
echo "date (UTC): $(date -u '+%Y-%m-%d %H:%M:%S %Z')"
echo "runner: $(uname -a)"
echo
echo "--- CPU ---"
nproc
grep -m1 "model name" /proc/cpuinfo || true
echo
echo "--- RAM ---"
free -m
echo
echo "--- Disk ---"
df -h /
echo
echo "--- Runtimes ---"
python3 --version
node --version
echo
echo "--- CPU load test (hashlib loop, ~20s) ---"
time python3 - <<'PY'
import hashlib, time
data = b"compute-runner" * 1024
n = 0
end = time.time() + 20
while time.time() < end:
    for _ in range(2000):
        data = hashlib.sha256(data).digest()
        n += 1
print(f"sha256 iterations: {n}")
PY
echo
echo "SELFTEST OK"
