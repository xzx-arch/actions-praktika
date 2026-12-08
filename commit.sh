#!/bin/bash

git status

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
