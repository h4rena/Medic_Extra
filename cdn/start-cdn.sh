#!/bin/bash
CONF="/home/hatsugoki/Web-dyn/Medic/cdn/apache-7777.conf"
PID="/home/hatsugoki/Web-dyn/Medic/cdn/apache-7777.pid"
if [ -f "$PID" ] && kill -0 "$(cat "$PID")" 2>/dev/null; then
    exit 0
fi
/usr/sbin/apache2 -t -f "$CONF" || exit 1
/usr/sbin/apache2 -f "$CONF" -k start
