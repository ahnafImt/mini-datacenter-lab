#!/bin/bash
NOW=$(date)
if grep -q UU /proc/mdstat; then RAID=OK; else RAID=DEGRADED; fi
DISK=$(df / --output=pcent | tail -n 1)
if ss -ltn | grep -q ':22'; then SSH=UP; else SSH=DOWN; fi
echo "$NOW RAID=$RAID DISK=$DISK SSH=$SSH" >> health.log

