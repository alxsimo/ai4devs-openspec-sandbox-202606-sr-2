#!/bin/sh

slugify() {
  printf '%s' "$1" \
    | tr '[:upper:]' '[:lower:]' \
    | tr -s ' _' '-' \
    | tr -cd 'a-z0-9-' \
    | sed 's/^-//;s/-$//'
}

slugify "$1"
