#!/usr/bin/env bash
# Utility functions for simple integer calculations.

is_integer() {
  local value="${1:-}"
  [[ "$value" =~ ^-?[0-9]+$ ]]
}

sum_numbers() {
  local total=0
  local number

  if [[ "$#" -eq 0 ]]; then
    echo "0"
    return 0
  fi

  for number in "$@"; do
    if ! is_integer "$number"; then
      echo "Error: '$number' is not an integer" >&2
      return 1
    fi
    total=$((total + number))
  done

  echo "$total"
}

factorial() {
  local number="${1:-}"
  local result=1
  local i

  if ! is_integer "$number" || (( number < 0 )); then
    echo "Error: factorial expects a non-negative integer" >&2
    return 1
  fi

  for ((i = 2; i <= number; i++)); do
    result=$((result * i))
  done

  echo "$result"
}
