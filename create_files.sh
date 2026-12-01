#!/bin/bash

for y in `seq -w 2026 2026`; do
  mkdir $y

  for i in `seq -w 1 12`; do
    mkdir $y/day-$i
    touch $y/day-$i/main.odin
    touch $y/day-$i/test_input.txt
    touch $y/day-$i/puzzle_input.txt
  done
done
