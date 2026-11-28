#!/usr/bin/env bash
set -euo pipefail

# Define your test arrays
K_VALUES=(512 1024 1536 2048 2560)
# "default" omits the flag (uses your binary's 3%). Add other numbers to test overrides.
IMBALANCE_VALUES=("default") 

# Define input files
# FS_NET="./examples/friendster_hypergraph.netl"
# UK_NET="./examples/uk-2005_paper.netl"
# SK_NET="./examples/sk-2005_paper.netl"
# RHG1_NET="./examples/RHG1_hypergraph.netl"
# RHG2_NET="./examples/RHG2_hypergraph.netl"
ER_NET="./examples/er-fact1.5s26.netl"

# Define base executables
BIN_CON="./deploy/freight_con"
BIN_CUT="./deploy/freight_cut"

# Pre-create output files
# for prefix in com_friend uk-2005 sk-2005 RHG1 RHG2 er-fact1.5s26; do
for prefix in er-fact1.5s26; do
    for op in con cut; do
        for k in "${K_VALUES[@]}"; do
            for imb in "${IMBALANCE_VALUES[@]}"; do
                touch "${prefix}_${op}_k${k}_imb${imb}_HCC_RR"
            done
        done
    done
done

run_one_set () {
    local bin="$1"
    local input="$2"
    local prefix="$3"
    local op="$4"
    
    for imb in "${IMBALANCE_VALUES[@]}"; do
        
        # Check if we should omit the flag for the default 3%
        local imb_flag=""
        if [[ "$imb" != "default" ]]; then
            imb_flag="--imbalance=$imb"
        fi

        for k in "${K_VALUES[@]}"; do
		
		echo "Running $op on $prefix with k=$k, imbalance=$imb ..."
            
            	# $imb_flag is left unquoted intentionally so Bash ignores it if it's empty
                "$bin" "$input" --k="$k" $imb_flag > "${prefix}_${op}_k${k}_imb${imb}_HCC_RR"
		
        done
    done
}

# Run the sets
# run_one_set "$BIN_CUT" "$UK_NET"   "uk-2005"    "cut"
# run_one_set "$BIN_CUT" "$SK_NET"   "sk-2005"    "cut"
# run_one_set "$BIN_CUT" "$FS_NET"   "com_friend" "cut"
# run_one_set "$BIN_CUT" "$RHG1_NET" "RHG1"       "cut"
# run_one_set "$BIN_CUT" "$RHG2_NET" "RHG2"       "cut"
run_one_set "$BIN_CUT" "$ER_NET" "er-fact1.5s26"       "cut"

# run_one_set "$BIN_CON" "$UK_NET"   "uk-2005"    "con" 
# run_one_set "$BIN_CON" "$SK_NET"   "sk-2005"    "con" 
# run_one_set "$BIN_CON" "$FS_NET"   "com_friend" "con" 
# run_one_set "$BIN_CON" "$RHG1_NET" "RHG1"       "con" 
# run_one_set "$BIN_CON" "$RHG2_NET" "RHG2"       "con" 
run_one_set "$BIN_CON" "$ER_NET" "er-fact1.5s26"       "con"

