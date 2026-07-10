#!/bin/sh
# Run the full verification suite with GHDL (no Vivado required).
#   ./scripts/run-sim.sh          run all self-checking testbenches
#   ./scripts/run-sim.sh --wave   also dump waveforms (build/*.ghw, view with GTKWave)
set -eu
cd "$(dirname "$0")/.."
mkdir -p build

WAVE=""
[ "${1:-}" = "--wave" ] && WAVE=1

run_tb() {
  tb="$1"; shift
  ghdl -e --std=08 --workdir=build -o "build/$tb" "$tb"
  if [ -x "build/$tb" ]; then
    # LLVM backend: the elaborated bench is a standalone executable.
    if [ -n "$WAVE" ]; then "./build/$tb" "$@" --wave="build/$tb.ghw"; else "./build/$tb" "$@"; fi
  else
    # mcode backend (e.g. CI): no executable is produced; use ghdl -r.
    if [ -n "$WAVE" ]; then ghdl -r --std=08 --workdir=build "$tb" "$@" --wave="build/$tb.ghw"; else ghdl -r --std=08 --workdir=build "$tb" "$@"; fi
  fi
}

ghdl -a --std=08 --workdir=build src/full_adder.vhd src/ripple_adder.vhd \
     sim/full_adder_check_tb.vhd sim/ripple_adder_check_tb.vhd sim/ripple_adder_tb.vhd

run_tb full_adder_check_tb
run_tb ripple_adder_check_tb
# The original stimulus bench ends in an indefinite wait; bound it to the
# 1000 ns window used in the lab.
run_tb ripple_adder_tb --stop-time=1000ns

echo "All simulations passed."
