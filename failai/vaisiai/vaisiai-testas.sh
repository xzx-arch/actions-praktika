#!/usr/bin/env bash

S=./vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
  echo "Kodas: $PASS / $((PASS + FAIL))"

else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
  echo "Kodas: $PASS / $((PASS + FAIL))"

fi

OUT=$("$S" Obuolys)
KODAS=$?

if [ "$OUT" == $"Pasirinktas vaisius: Obuolys" ] && [ "$KODAS" -eq 0 ]; then
	echo "Obuolio testas pavyko"
	PASS=$((PASS + 1))
	echo "Kodas: $PASS / $((PASS + FAIL))"
else 
	echo "Obuolio testas nepavyko"
	FAIL=$((FAIL + 1))
  	echo "Kodas: $PASS / $((PASS + FAIL))"
fi


if (( "$PASS"==$((PASS + FAIL)) )); then
	echo "Patikra pavyko!"
	exit 0
else
	echo "Patikra nepavyko"
	exit 1
fi
