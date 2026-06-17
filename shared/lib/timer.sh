#!/usr/bin/env bash
# Time-box tracking helper
# Usage: source timer.sh; START_TIMER; ... ; ELAPSED=$(STOP_TIMER)
START_TIMER() { _TIMER_START=$(date +%s); }
STOP_TIMER()  { echo $(( $(date +%s) - _TIMER_START )); }
ELAPSED_HUMAN() {
  local secs=$(STOP_TIMER)
  printf "%dm %ds" $((secs/60)) $((secs%60))
}
