#!/usr/bin/env bash
# Utility functions for text normalization.

trim() {
  local value="${1:-}"
  value="${value#"${value%%[![:space:]]*}"}"
  value="${value%"${value##*[![:space:]]}"}"
  printf '%s\n' "$value"
}

slugify() {
  local value="${1:-}"
  value="$(trim "$value")"
  value="${value,,}"
  value="$(printf '%s' "$value" | tr -cs '[:alnum:]' '-')"
  value="${value#-}"
  value="${value%-}"
  printf '%s\n' "$value"
}
