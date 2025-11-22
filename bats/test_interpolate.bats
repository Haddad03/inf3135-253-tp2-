#!/usr/bin/env bats

load bats-support/load
load bats-assert/load

setup() {
  cd "$BATS_TEST_DIRNAME/.." || exit 1
}

@test "tempo interpolate with simple timeseries works" {
  run bin/tempo interpolate < examples/3_10s.ts
  assert_success
  assert_line --index 0 "2025-09-01T09:00:00 10"
  assert_line --index 5 "2025-09-01T09:00:05 20"
  assert_line --index 10 "2025-09-01T09:00:10 15"
}

@test "tempo interpolate with single observation works" {
  cat > /tmp/test_single.ts << EOF
2025-01-01T00:00:00
0 42
EOF
  run bin/tempo interpolate < /tmp/test_single.ts
  assert_success
  assert_line "2025-01-01T00:00:00 42"
}

@test "tempo interpolate with empty timeseries works" {
  run bin/tempo interpolate < examples/empty.ts
  assert_success
}

@test "tempo interpolate with extra arguments fails" {
  run bin/tempo interpolate extra < examples/3_10s.ts
  assert_failure
  assert_output --partial "too many arguments to 'interpolate' subcommand"
}