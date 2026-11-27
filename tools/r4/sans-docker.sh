#!/bin/sh
# acid r4 : joue `make demarrer` avec un PATH où docker n'existe pas.
# Attendu : « Docker n'est pas installé sur cet ordinateur. » et un code de sortie non nul.
cd "$(dirname "$0")/../.." || exit 1
d=$(mktemp -d)
for f in /usr/bin/*; do
  if [ "${f#/usr/bin/docker}" = "$f" ]; then ln -s "$f" "$d/"; fi
done
env -u DOCKER_HOST PATH="$d" /usr/bin/make demarrer
code=$?
rm -rf "$d"
echo "exit=$code"
