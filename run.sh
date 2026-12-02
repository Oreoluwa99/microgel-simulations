#!/usr/bin/env bash
# Compile and run one of the simulation programs.
# Usage:   ./run.sh Hertz/HertzSpheresApp
# (give the path under src/org/opensourcephysics/sip/, without ".java")
set -euo pipefail
if [ $# -ne 1 ]; then
  echo "Usage: ./run.sh Hertz/HertzSpheresApp"
  exit 1
fi
cd "$(dirname "$0")"
mkdir -p classes
javac -nowarn -encoding UTF-8 -d classes -cp "classes:lib/*" -sourcepath src \
  "src/org/opensourcephysics/sip/$1.java"
java -cp "classes:lib/*" "org.opensourcephysics.sip.${1//\//.}"
