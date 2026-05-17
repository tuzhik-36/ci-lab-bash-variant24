#!/usr/bin/env bats

setup() {
  load '../src/text_utils.sh'
}

@test "trim removes spaces around a string" {
  run trim "   hello world   "
  [ "$status" -eq 0 ]
  [ "$output" = "hello world" ]
}

@test "slugify converts text to URL-friendly slug" {
  run slugify " GitHub Actions CI Lab! "
  [ "$status" -eq 0 ]
  [ "$output" = "github-actions-ci-lab" ]
}
