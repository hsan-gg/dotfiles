#!/usr/bin/env bash
# Behavior test for aur-check's flag_packages, on a fixed AUR RPC response.
set -euo pipefail
source ~/.local/bin/aur-check

now=1800000000
old=$((now - 365 * 86400))
rpc=$(cat <<EOF
{"results":[
 {"Name":"good","Maintainer":"alice","OutOfDate":null,"NumVotes":500,"FirstSubmitted":$old,"Version":"1.0-1"},
 {"Name":"orphan","Maintainer":null,"OutOfDate":null,"NumVotes":500,"FirstSubmitted":$old,"Version":"1.0-1"},
 {"Name":"stale","Maintainer":"bob","OutOfDate":1700000000,"NumVotes":500,"FirstSubmitted":$old,"Version":"2.0-1"},
 {"Name":"fresh","Maintainer":"eve","OutOfDate":null,"NumVotes":2,"FirstSubmitted":$((now - 86400)),"Version":"1.0-1"}
]}
EOF
)
got=$(flag_packages "$rpc" "$now" <<'EOF'
good 1.0-1
orphan 1.0-1
stale 1.0-1
fresh 1.0-1
gone 3.0-1
EOF
)
want='orphan 1.0-1: orphaned
stale 1.0-1: flagged out-of-date,update 2.0-1 available
fresh 1.0-1: new package (<90 days),2 votes
gone 3.0-1: NOT IN AUR (removed, renamed, or moved to the official repos: find out which)'

if [[ $got == "$want" ]]; then echo 'PASS'; else diff <(echo "$want") <(echo "$got"); exit 1; fi
