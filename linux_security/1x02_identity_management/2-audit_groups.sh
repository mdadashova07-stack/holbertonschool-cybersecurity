#!/bin/bash
awk -F: '$3 >= 1000 {print $1}' "$1" | while read user
do
    groups=$(id -nG "$user")

    for group in disk docker shadow
    do
        if echo "$groups" | grep -qw "$group"; then
            echo "$user:$group"
        fi
    done
done
