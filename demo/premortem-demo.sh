#!/usr/bin/env bash
# Reenactment of a premortem skill session, used to render assets/demo.gif via VHS.
# The output is representative, not a live capture. The example is a personal side project.
set -u

A=$'\033[38;5;179m'   # amber accent (matches the badge color)
RED=$'\033[38;5;167m' # soft red for the most dangerous flag
B=$'\033[1m'          # bold
D=$'\033[2m'          # dim
R=$'\033[0m'          # reset

type_out() { local s="$1" i; for ((i = 0; i < ${#s}; i++)); do printf '%s' "${s:$i:1}"; sleep 0.015; done; printf '\n'; }

printf '\033[2J\033[H'
sleep 0.4

# The user's plan — a real, modest, solo side-project decision.
printf '%s' "${A}> ${R}"
type_out "premortem this: migrating my side project from SQLite to Postgres this weekend, solo, no staging"
sleep 0.6

# The mechanism — this is the difference from just asking "is this safe?"
printf "${D}premortem · instead of \"is this safe?\" it assumes the plan already failed,${R}\n"
sleep 0.2
printf "${D}            then investigates every way it could have died — in parallel…${R}\n"
sleep 1.5

printf "\n${B}## Premortem: SQLite -> Postgres on a solo side project, one weekend, no staging${R}\n\n"
sleep 0.5
printf "${D}It's six months out. This plan failed. Here's the autopsy.${R}\n\n"
sleep 0.7

printf "${B}Most likely failure${R} — SQLite's loose typing let bad rows live for months. The strict\n"
printf "Postgres import rejects or silently coerces them, and you notice corrupted data after cutover.\n"
sleep 0.9
printf "${B}Most dangerous failure${R} — No staging, no rollback. The migration half-finishes Sunday night,\n"
printf "the app is pointed at Postgres, and there is no clean way back to SQLite.\n"
sleep 0.9
printf "${B}Hidden assumption${R} — ${D}that your queries are portable and a connection-string swap is all it takes.${R}\n\n"
sleep 1.0

printf "${B}### Failure modes${R}\n"
sleep 0.3
printf "1. ${B}Type/schema mismatch${R} ${A}(most likely)${R} — loose rows break a strict import. ${D}Watch: row counts don't match.${R}\n"
sleep 0.5
printf "2. ${B}No rollback path${R} ${RED}(most dangerous)${R} — half-migrated, can't revert. ${D}Watch: no tested way back.${R}\n"
sleep 0.5
printf "3. ${B}Connection handling${R} — file semantics vs a real pool. ${D}Watch: \"too many clients\" under normal use.${R}\n"
sleep 0.5
printf "4. ${B}Solo on a weekend${R} — it breaks at 11pm, no one to help. ${D}Watch: scope creeping past Saturday.${R}\n"
sleep 0.9

printf "\n${B}### Revised plan${R}\n"
sleep 0.3
printf "1. Dump and restore into a local Postgres first; diff row counts and sample rows before touching live.\n"
sleep 0.5
printf "2. Put the DB backend behind one env var, so you can flip back to SQLite in seconds.\n"
sleep 0.5
printf "3. Run the app on Postgres locally for a full day of normal use before the migration weekend.\n"
sleep 0.9

printf "\n${B}### Before you commit${R}\n"
sleep 0.3
printf "${D}[ ]${R} Row counts match between SQLite and Postgres after import.\n"
sleep 0.4
printf "${D}[ ]${R} App runs a full session on Postgres locally — auth, writes, reads.\n"
sleep 0.4
printf "${D}[ ]${R} One-command rollback to SQLite verified.\n"
sleep 2.2
