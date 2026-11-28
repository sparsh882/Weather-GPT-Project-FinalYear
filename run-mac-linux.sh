#!/bin/bash
cd "$(dirname "$0")"
[ -d node_modules/concurrently ] || npm run install:all
(sleep 6; (xdg-open http://localhost:5173 || open http://localhost:5173) >/dev/null 2>&1) &
npm run dev
