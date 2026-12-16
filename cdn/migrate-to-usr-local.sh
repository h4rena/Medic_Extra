#!/bin/bash
set -e
SRC="/home/hatsugoki/Web-dyn/Medic/cdn/patient"
DST="/usr/local/cdn/patient"
if [ ! -w "$DST" ]; then
    echo "Dossier non inscriptible : $DST" >&2
    echo "Lance d'abord : sudo chown -R $(id -un):$(id -gn) $DST" >&2
    exit 1
fi
mkdir -p "$DST"
cp -a "$SRC/." "$DST/"
echo "QR codes migres vers $DST"
