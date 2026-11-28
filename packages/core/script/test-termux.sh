#!/bin/sh
# Copyright (c) 2026 Tom05ivier-commits
# Jalankan test core dengan direktori sementara di filesystem yang dapat dipilih.
# script/test.ts tetap menimpa HOME ke direktori di bawah TMPDIR.
set -eu

base="${OPENCODE_TEST_TMP_BASE:-/root/opencode-test-tmp}"
mkdir -p "$base"
export TMPDIR="$base"

exec bun run script/test.ts "$@"
