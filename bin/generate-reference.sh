#!/usr/bin/env bash
DEV=../mojo.js
PROD=./mojo.js-main
if [ -d "$DEV" ]; then
  SRC=$DEV
  echo "Generating reference documentation for $SRC (dev)."
elif [ -d "$PROD" ]; then
  SRC=$PROD
  echo "Generating reference documentation for $SRC (production)."
else
  echo "No mojo.js sources found."
  exit 0
fi

# mojo.js is an npm workspaces monorepo, document every package
npx typedoc --entryPointStrategy packages "$SRC"/packages/* --out public/reference
