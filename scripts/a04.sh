#!/bin/bash
mkdir -p results
grep "2026-09-20 03:" data/access.log | wc -l > results/a04.txt
