#!/usr/bin/env bash
set -euo pipefail
kubectl rollout undo deploy/feast-feature-store
