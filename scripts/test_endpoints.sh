#!/usr/bin/env bash
# Updated endpoint tester for development environments
set -u

FAIL=0

test_url() {
  name=$1; url=$2; allow_404=${3:-false}
  printf "Testing %s (%s): " "$name" "$url"
  for i in 1 2 3 4 5; do
    status=$(curl -sS -o /dev/null -w "%{http_code}" --connect-timeout 3 "$url" || echo "000")
    
    # Success condition:
    # - Normal endpoints: any 2xx/3xx
    # - If allow_404 is true: only accept 404 or 304 as success (do not accept 2xx/3xx)
    if [ "$status" != "000" ] && { { [ "$allow_404" = true ] && { [ "$status" -eq 404 ] || [ "$status" -eq 304 ]; }; } || { [ "$allow_404" != true ] && [ "$status" -ge 200 ] && [ "$status" -lt 400 ]; }; }; then
      echo "OK (HTTP $status)"
      return 0
    fi
    printf "."
    sleep 1
  done
  echo "FAIL (HTTP $status)"
  FAIL=1
}

# Ensure script dir exists
mkdir -p scripts

# 1. Vite Dev Server Client (Active in Dev)
test_url "3DGenStudio Client (Vite)" "http://localhost:5173/"

# 2. Production Assets Server (Commented out in Dev because it runs on 5173 instead)
# test_url "3DGenStudio Client (served on host)" "http://localhost:3000/"

# 3. Backend API (Passing 'true' to allow 404 as a valid ping response)
test_url "3DGenStudio Backend (API)" "http://localhost:3001/api/projects"
test_url "3DGenStudio Backend (API)" "http://localhost:3001/" true

# 4. ComfyUI
test_url "ComfyUI (optional)" "http://localhost:8188/"

if [ "$FAIL" -ne 0 ]; then
  echo "One or more endpoints failed"
  exit 2
fi

echo "🎉 All development endpoints responded OK"
exit 0