#!/bin/bash

KODAS=0
PAVYKO=0
KLAIDA=0

./http.sh 200 1>/dev/null

KODAS="$?"

if [[ $KODAS == 0 ]]; then
	echo "200 patikra pavyko"
else 
	echo "200 patikra nepavyko"
	exit 1
fi

