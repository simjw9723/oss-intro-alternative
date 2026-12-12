#!/bin/bash
mkdir -p results

wc -l < data/access.log > results/a01.txt
grep ' srv1$' data/access.log| wc -l >> results/a01.txt
grep ' srv1$' data/access.log| grep "POST" | wc -l >> results/a01.txt

