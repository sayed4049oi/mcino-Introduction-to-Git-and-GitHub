#!/usr/bin/env bash

set -euo pipefail

read -r -p "Enter the principal: " principal
read -r -p "Enter rate of interest per year: " rate
read -r -p "Enter time period in years: " time

if ! interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" '
  BEGIN {
    number = "^[0-9]+([.][0-9]+)?$"
    if (p !~ number || r !~ number || t !~ number) {
      exit 1
    }
    printf "%.2f", (p * r * t) / 100
  }
'); then
  printf 'Error: principal, rate, and time must be non-negative numbers.\n' >&2
  exit 1
fi

printf 'The simple interest is: %s\n' "$interest"
