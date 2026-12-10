#!/bin/bash

#$1 aplankalo kelias
#$2 failas
#$3 failas 2


if [[ ! $# == 3 ]]; then
	echo "Naudojimas: ./projekto-patikra.sh <aplankalas> <failas1> <failas2>" >&1
	exit 1

fi

if [[ -d "$1" &&  -f "$1/$2" && -f "$1/$3" ]]; then
	echo "Projektas paruostas"
	exit 0
elif [[ -d "$1" && ! -f "$1/$2" || ! -f "$1/$3" ]]; then
	echo "Truksta bent 1 failo"
	exit 1
else
	echo "Truksta aplankalo"
	exit 1
fi


