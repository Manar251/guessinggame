#!/usr/bin/env bash

function devine_fichiers {
  local nb_reel
  nb_reel=$(ls -1 | wc -l)

echo "Devinez combien de fichiers se trouvent dans le repertoire actuel :"

while true
do
  read -p "Ta proposition : " proposition

  if [[ $proposition -lt $nb_reel ]]
  then
    echo "Trop bas !"
  elif [[ $proposition -gt $nb_reel ]]
  then
    echo "Trop haut !"
  else
    echo "Bravo ! $nb_reel fichiers, c'est correct! "
    break
  fi
done
}

devine_fichiers

