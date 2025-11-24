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

@test "tempo interpolate with extra argument fails" {
  run bin/tempo interpolate extra < examples/3_10s.ts
  assert_failure
  assert_output --partial "unknown option 'extra'"
}

# Tests for -s option

@test "tempo interpolate with -s 2s works" {
  run bin/tempo interpolate -s 2s < examples/3_10s.ts
  assert_success
  assert_line --index 0 "2025-09-01T09:00:00 10"
  assert_line --index 1 "2025-09-01T09:00:02 14"
  assert_line --index 2 "2025-09-01T09:00:04 18"
  # La dernière ligne devrait être 2025-09-01T09:00:10 15
  run bash -c "bin/tempo interpolate -s 2s < examples/3_10s.ts | tail -1"
  assert_output "2025-09-01T09:00:10 15"
}

@test "tempo interpolate with --step works" {
  run bin/tempo interpolate --step 2s < examples/3_10s.ts
  assert_success
  assert_line --index 0 "2025-09-01T09:00:00 10"
}

@test "tempo interpolate with -s 5s works" {
  run bin/tempo interpolate -s 5s < examples/3_10s.ts
  assert_success
  assert_line --index 0 "2025-09-01T09:00:00 10"
  assert_line --index 1 "2025-09-01T09:00:05 20"
  assert_line --index 2 "2025-09-01T09:00:10 15"
}

@test "tempo interpolate with -s without argument fails" {
  run bin/tempo interpolate -s < examples/3_10s.ts
  assert_failure
  assert_output --partial "option -s requires an argument"
}

@test "tempo interpolate with invalid step format fails" {
  run bin/tempo interpolate -s invalid < examples/3_10s.ts
  assert_failure
  assert_output --partial "invalid step format"
}

@test "tempo interpolate with invalid step unit fails" {
  run bin/tempo interpolate -s 5x < examples/3_10s.ts
  assert_failure
  assert_output --partial "invalid step unit"
}

@test "tempo interpolate with negative step fails" {
  run bin/tempo interpolate -s -5s < examples/3_10s.ts
  assert_failure
}

@test "tempo interpolate with unknown option fails" {
  run bin/tempo interpolate --unknown < examples/3_10s.ts
  assert_failure
  assert_output --partial "unknown option"
}