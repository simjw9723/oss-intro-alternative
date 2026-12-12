#!/bin/bash
mkdir -p results
grep ' srv1$ ' data/access.log | awk '{print $3}' | sort | uniq -c | sort -nr | head -5 > results/a03.txt
