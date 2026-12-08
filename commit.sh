#!/bin/bash
git status

if [[ $# == 0 ]]; then

	echo "Ar norite testi?"
	read -r pasirinkimas

	if [[ "$pasirinkimas" == "taip"  ]]; then
		git add .
		echo "Koks commit?"
		read -r commit
		git commit -m "$commit"
		git push
	else
		echo "Viso gero"

	fi

elif [[ $# == 1 ]]; then

	commit="$1"
	git add .
	git commit -m "$commit"
	git push
else
	echo "Naudojimas ./commit.sh [commitas]" >&2
	exit 2

fi
