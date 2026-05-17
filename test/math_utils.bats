#!/usr/bin/env bats

setup() {
  load '../src/math_utils.sh'
}

@test "is_integer accepts positive and negative integers" {
  run is_integer "-42"
  [ "$status" -eq 0 ]

  run is_integer "105"
  [ "$status" -eq 0 ]
}

@test "is_integer rejects non-integer values" {
  run is_integer "12.5"
  [ "$status" -eq 1 ]
}

@test "sum_numbers returns the sum of all arguments" {
  run sum_numbers 5 -2 7
  [ "$status" -eq 0 ]
  [ "$output" = "10" ]
}

@test "sum_numbers fails on invalid input" {
  run sum_numbers 5 abc 7
  [ "$status" -eq 1 ]
  [[ "$output" == *"not an integer"* ]]
}

@test "factorial returns 120 for 5" {
  run factorial 5
  [ "$status" -eq 0 ]
  [ "$output" = "120" ]
}

@test "factorial rejects negative values" {
  run factorial -1
  [ "$status" -eq 1 ]
  [[ "$output" == *"non-negative integer"* ]]
}
