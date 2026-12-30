#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Only these Markdown files have generated notebook counterparts.
notebooks=(
  book/additional/beam.md
  book/additional/beam_kinked.md
  book/additional/frame.md
  book/additional/hinged_beam.md
  book/lecture1/displacements_calculations.md
  book/lecture1/other_elements.md
  book/lecture1/recap.md
  book/lecture2/example_calculations.md
  book/lecture2/fem.md
  book/lecture2/postprocessing.md
  book/workshop1/Workshop_1_Apply.md
  book/workshop1/Workshop_1_Implement.md
  book/workshop2/Workshop_2_Apply.md
  book/workshop2/Workshop_2_Implement.md
)

jupytext --update --to ipynb "${notebooks[@]}"