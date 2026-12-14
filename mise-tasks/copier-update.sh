#!/bin/bash
set -o errexit
set -o nounset
set -o pipefail

readarray -d '' -t answers_files < <(
  find '.config/copier/' -name '.copier-answers.*' -type f -print0
)
for answers_file in "${answers_files[@]}"; do
  printf '::group::%s\n' "$answers_file"
  copier recopy --answers-file "$answers_file" "$@"
  echo '::endgroup::'
done
