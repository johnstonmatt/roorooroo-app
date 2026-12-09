#!/usr/bin/env bash
#
# Build the static frontend and push it to the `roorooroo-web` Supabase Compute
# (deno task web:deploy). The push uploads frontend/ as it is and builds
# nothing, so this is the build step.
#
# `next build` bakes NEXT_PUBLIC_* into the bundle, and frontend/.env.local
# points at the local stack and outranks .env.production. Only the process
# environment beats it, so the target project is taken from there:
#
#   NEXT_PUBLIC_SUPABASE_URL=https://<ref>.supabase.co \
#   NEXT_PUBLIC_SUPABASE_ANON_KEY=<publishable key> \
#   deno task web:deploy

set -euo pipefail

: "${NEXT_PUBLIC_SUPABASE_URL:?set it to the URL of the target project}"
: "${NEXT_PUBLIC_SUPABASE_ANON_KEY:?set it to the publishable key of the target project}"
# Present-but-empty keeps .env.local's local value out; api-client.ts then
# derives the function URL from NEXT_PUBLIC_SUPABASE_URL.
export NEXT_PUBLIC_API_BASE_URL="${NEXT_PUBLIC_API_BASE_URL:-}"

cd "$(dirname "$0")/../frontend"
pnpm build

# Last line of defence against shipping a site wired to the local stack.
if grep -rlqE '127\.0\.0\.1:54321|localhost:54321' out; then
  echo "error: frontend/out references the local Supabase stack; refusing to push." >&2
  exit 1
fi

cd ..
supabase compute push roorooroo-web "$@"
