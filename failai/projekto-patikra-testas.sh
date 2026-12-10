#!/bin/bash

./projekto-patikra.sh projektas README.md config.txt 1>/dev/null

KODAS="$?"

PASS=0
FAIL=0

if [[ "$KODAS" == 0 ]]; then
	echo "Testas pavyko su teisingais failais, gautas kodas $KODAS"
	((PASS++))
else
	echo "Testas nepavyko su teisingais failais, gautas kodas $KODAS"
	((FAIL++))
fi


./projekto-patikra.sh projekta README.md config.txt 1>/dev/null
KODAS="$?"

if [[ "$KODAS" == 1 ]]; then
	echo "Testas pavyko su neegzistuojancia direktorija, gautas kodas $KODAS"
	((PASS++))
else
	echo "Testas nepavyko su neegzistuojancia direktorija, gautas kodas $KODAS"
	((FAIL++))
fi

echo "Islaikyta $PASS/$((PASS+FAIL))"
