#!/bin/bash
# SPDX-FileCopyrightText: 2026 Yuusyou Mihara
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗"
    res=1
}

res=0

### NORMAL INPUT ###
out=$(seq 5 | ./plus)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = 15 ] || ng "$LINENO"

### STRANGE INPUT ###
out=$(echo あ | ./plus)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo | ./plus)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

### SENSOR JUMP ###
out=$(printf '10\n11\n12\n40\n41\n' | ./sensor_jump 10)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "4 40" ] || ng "$LINENO"

out=$(printf '10\n12\n22\n24\n' | ./sensor_jump 10)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '1.5\n2\n10.5\n' | ./sensor_jump 5)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "3 10.5" ] || ng "$LINENO"

out=$(printf '10\nbad\n' | ./sensor_jump 10 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '\n' | ./sensor_jump 10 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '10\n20\n' | ./sensor_jump 0 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '10\n20\n' | ./sensor_jump 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(printf '10\n20\n' | ./sensor_jump abc 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"


[ "${res}" = 0 ] && echo OK
exit "$res"
