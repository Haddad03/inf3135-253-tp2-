#!/usr/bin/env bats

# Test validation of 'describe' subcommand

@test "describe without extra arguments succeeds" {
  run bin/tempo describe < examples/6.ts
  [ "$status" -eq 0 ]
}

@test "describe with one extra argument fails" {
  run bin/tempo describe extra < examples/6.ts
  [ "$status" -eq 1 ]
  [[ "$output" == *"too many arguments to 'describe' subcommand"* ]]
}

@test "describe with multiple extra arguments fails" {
  run bin/tempo describe arg1 arg2 arg3 < examples/6.ts
  [ "$status" -eq 1 ]
  [[ "$output" == *"too many arguments to 'describe' subcommand"* ]]
}

# Test validation of 'show' subcommand

@test "show without extra arguments succeeds" {
  run bin/tempo show < examples/6.ts
  [ "$status" -eq 0 ]
}

@test "show with one extra argument fails" {
  run bin/tempo show extra < examples/6.ts
  [ "$status" -eq 1 ]
  [[ "$output" == *"too many arguments to 'show' subcommand"* ]]
}

@test "show with multiple extra arguments fails" {
  run bin/tempo show arg1 arg2 < examples/6.ts
  [ "$status" -eq 1 ]
  [[ "$output" == *"too many arguments to 'show' subcommand"* ]]
}

# Test validation of 'help' subcommand

@test "help without extra arguments succeeds" {
  run bin/tempo help
  [ "$status" -eq 0 ]
}

@test "help with one extra argument fails" {
  run bin/tempo help extra
  [ "$status" -eq 1 ]
  [[ "$output" == *"too many arguments to 'help' subcommand"* ]]
}

@test "help with multiple extra arguments fails" {
  run bin/tempo help arg1 arg2
  [ "$status" -eq 1 ]
  [[ "$output" == *"too many arguments to 'help' subcommand"* ]]
}