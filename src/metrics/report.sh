#!/usr/bin/env bash


generate_report() {

    metrics_init

    local total

    total=$(metrics_count)

    echo "Metrics Report"
    echo
    echo "Total Events: $total"
    echo
    echo "Command Reliability"
    echo

    awk '
    {
        command=""; result="";

        if (match($0, /"command":"[^"]+"/)) {
            command=substr($0, RSTART+11, RLENGTH-12);
        }

        if (match($0, /"result":"[^"]+"/)) {
            result=substr($0, RSTART+10, RLENGTH-11);
        }

        if (command != "" && result == "success")
            success[command]++;

        if (command != "" && result == "failure")
            failure[command]++;
    }

    END {

        for (cmd in success)
            commands[cmd]=1;

        for (cmd in failure)
            commands[cmd]=1;

        for (cmd in commands) {

            s = success[cmd] + 0;
            f = failure[cmd] + 0;

            printf "%s\n", cmd;
            printf "    success: %d\n", s;
            printf "    failure: %d\n\n", f;
        }
    }
    ' "$METRICS_FILE"
}