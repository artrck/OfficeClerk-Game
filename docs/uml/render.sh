#!/usr/bin/env bash
set -euo pipefail

# Regenerate all UML diagrams from the PlantUML sources.
# Requirements: plantuml (Homebrew), graphviz, a Java runtime.

cd "$(dirname "$0")"

export PLANTUML_LIMIT_SIZE=16384

plantuml -charset UTF-8 -tsvg ./*.puml
plantuml -charset UTF-8 -tpng ./*.puml

echo "UML diagrams regenerated in $(pwd)"
