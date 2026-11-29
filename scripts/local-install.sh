#!/usr/bin/env bash
set -euo pipefail
project_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
build_dir="$project_dir/build"

# A compiled KWin effect must match the installed KWin exactly. Reconfigure
# from scratch when KWin changed since the last build, so stale objects built
# against older headers are never installed.
kwin_config=$(ls /usr/lib*/cmake/KWin/KWinConfigVersion.cmake 2>/dev/null | head -n1 || true)
stamp="$build_dir/.kwin-config-stamp"
if [[ -n $kwin_config && -f $stamp ]] && ! cmp -s "$kwin_config" "$stamp"; then
  printf '%s\n' 'KWin changed since the last build; rebuilding from scratch.'
  rm -rf -- "$build_dir"
fi

cmake -S "$project_dir" -B "$build_dir" -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=/usr -DBUILD_TESTING=ON
cmake --build "$build_dir" --parallel "$(nproc 2>/dev/null || echo 4)"
ctest --test-dir "$build_dir" --output-on-failure
sudo cmake --install "$build_dir"
[[ -n $kwin_config ]] && cp -- "$kwin_config" "$stamp"
printf '%s\n' 'Ballsack Scroll installed. Log out and back in, then enable it in Desktop Effects.'
