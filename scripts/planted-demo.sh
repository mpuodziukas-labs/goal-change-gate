#!/bin/bash
# Planted-failure demo for the README first screen: runs on a scratch copy or a temp file,
# never edits the tree. Expected exit code: 1.
GOAL_GUARD_KEY=synthetic-demo-key-not-a-secret python3 goalguard.py tests/fixtures/red_forged_owner.jsonl
