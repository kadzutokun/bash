#!/usr/bin/env bash
# extrasens — игра "Экстрасенс" (0..9)

set -u

RESET=$'\e[0m'
RED=$'\e[31m'
GREEN=$'\e[32m'

steps=0
hits=0
miss=0
declare -a last=()     # массив строк с цветом

print_stats() {
  total=$((hits + miss))
  if [[ $total -eq 0 ]]; then
    echo "Hit: 0% Miss: 0%"
  else
    hitp=$(( 100 * hits / total ))
    missp=$(( 100 - hitp ))
    echo "Hit: ${hitp}% Miss: ${missp}%"
  fi
  # выводим последние 10 значений
  echo -n "Numbers: "
  # печатаем как есть (в last уже встроены цвета)
  local start=0
  (( ${#last[@]} > 10 )) && start=$((${#last[@]} - 10))
  for ((i=start; i<${#last[@]}; i++)); do
    printf "%s " "${last[i]}"
  done
  echo
}

while :; do
  steps=$((steps+1))
  secret=$(( RANDOM % 10 ))

  echo -n "Step: ${steps}
Please enter number from 0 to 9 (q - quit): "
  IFS= read -r inp || exit 0
  [[ $inp == "q" ]] && exit 0

  if [[ ! $inp =~ ^[0-9]$ ]]; then
    echo "Invalid input. Try again."
    steps=$((steps-1))
    continue
  fi

  if [[ $inp -eq $secret ]]; then
    echo "Hit!"
    hits=$((hits+1))
    last+=( "${GREEN}${secret}${RESET}" )
  else
    echo "Miss! My number: $secret"
    miss=$((miss+1))
    last+=( "${RED}${secret}${RESET}" )
  fi

  print_stats
done
