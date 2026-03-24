#!/usr/bin/env bash
set -euo pipefail

# Define your test arrays
K_VALUES=(512 1024 1536 2048 2560)


# Define input files
FS_NET="./examples/comfriendster_rownet.netl"
UK_NET="./examples/uk-2005_paper.netl"
SK_NET="./examples/sk-2005_paper.netl"
RHG1_NET="./examples/RHG1_hypergraph.netl"
RHG2_NET="./examples/RHG2_hypergraph.netl"

# Define base executables
BIN_CON="./deploy/freight_con"
BIN_CUT="./deploy/freight_cut"

# Pre-create output files
for prefix in com_friend uk-2005 sk-2005 RHG1 RHG2; do
    for op in con cut; do
        for k in "${K_VALUES[@]}"; do
            for gamma in 1 1.25 1.5 1.75 2 2.25 2.5 2.75 3 3.25 3.5 3.75 4; do
                touch "${prefix}_${op}_k${k}_gamma${gamma}"
            done
        done
    done
done

run_one_set () {
    local bin="$1"
    local input="$2"
    local prefix="$3"
    local op="$4"
    
   

    for k in "${K_VALUES[@]}"; do
        for gamma in 1 1.25 1.5 1.75 2 2.25 2.5 2.75 3 3.25 3.5 3.75 4; do
        echo "Running $op on $prefix with k=$k and gamma=$gamma..."
            
        "$bin" "$input" --k="$k" gamma > "${prefix}_${op}_k${k}_gamma${gamma}"
    done

}

# Run the sets
run_one_set "$BIN_CON" "$FS_NET"   "com_friend" "con" 
run_one_set "$BIN_CON" "$UK_NET"   "uk-2005"    "con" 
run_one_set "$BIN_CON" "$SK_NET"   "sk-2005"    "con" 
run_one_set "$BIN_CON" "$RHG1_NET" "RHG1"       "con" 
run_one_set "$BIN_CON" "$RHG2_NET" "RHG2"       "con" 

run_one_set "$BIN_CUT" "$FS_NET"   "com_friend" "cut" 
run_one_set "$BIN_CUT" "$UK_NET"   "uk-2005"    "cut" 
run_one_set "$BIN_CUT" "$SK_NET"   "sk-2005"    "cut" 
run_one_set "$BIN_CUT" "$RHG1_NET" "RHG1"       "cut" 
run_one_set "$BIN_CUT" "$RHG2_NET" "RHG2"       "cut"