#!/usr/bin/env bash
set -euo pipefail

K_VALUES="128 256 512"

UK_NET="./examples/uk-2005_paper.netl"
SK_NET="./examples/sk-2005_paper.netl"
FS_NET="./examples/friendster_paper.netl"


BIN_CON="./deploy/freight_con"
BIN_CUT="./deploy/freight_cut"

# Pre-create output files (optional, not required)

for prefix in com_friend  uk-2005 sk-2005 ; do
    for op in con cut; do
        for k in $K_VALUES; do
            touch "${prefix}_${op}_${k}"
        done
    done
done


run_one_set () {
    local bin="$1"
    local input="$2"
    local prefix="$3"
    local op="$4"

    
    for k in $K_VALUES; do
        echo "Running $op on $prefix with k=$k..."
        "$bin" "$input" --k="$k" > "${prefix}_${op}_${k}"
    done
}

# uk con / sk con / uk cut / sk cut
run_one_set "$BIN_CON" "$FS_NET" "com_friend" "con" 
run_one_set "$BIN_CON" "$UK_NET" "uk-2005" "con" 
run_one_set "$BIN_CON" "$SK_NET" "sk-2005" "con" 

run_one_set "$BIN_CUT" "$FS_NET" "com_friend" "cut" 
run_one_set "$BIN_CUT" "$UK_NET" "uk-2005" "cut" 
run_one_set "$BIN_CUT" "$SK_NET" "sk-2005" "cut" 