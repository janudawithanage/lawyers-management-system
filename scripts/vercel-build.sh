#!/usr/bin/env bash
#
# Build the SL-LMS frontend for Vercel.
#
# Vercel deploys the web application only: the Express API in `backend/` is a
# long-lived server, not a static bundle, so the root `npm run build` (which
# also runs the backend's environment check) must not be used here. That check
# requires the untracked `.env`, and it is what fails a default Vercel build.
#
# `frontend/vite.config.js` validates VITE_API_URL and VITE_APP_URL before it
# builds, so both must hold a valid absolute URL. Values set in the Vercel
# project's environment win; otherwise they are derived from the deployment's
# own URL so a fresh import still deploys.
set -euo pipefail

# The production domain when Vercel exposes it, else this deployment's URL.
host="${VERCEL_PROJECT_PRODUCTION_URL:-${VERCEL_URL:-localhost:5173}}"

export VITE_APP_URL="${VITE_APP_URL:-https://${host}}"
export VITE_API_URL="${VITE_API_URL:-https://${host}/api/v1}"

echo "Building frontend with VITE_APP_URL=${VITE_APP_URL} VITE_API_URL=${VITE_API_URL}"

npm run build --workspace frontend
