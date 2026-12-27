#!/bin/sh
# Pokrece sve testbenceve redom. Poziv iz ovog foldera: sh run_all.sh
# Rezultati su u folderu log.
mkdir -p log
for tb in */tb_*.vhd
do
  ime=`basename $tb .vhd`
  xrun -v200x -f files.f -top $ime -l log/$ime.log > /dev/null 2>&1
  if grep "KRAJ TESTA" log/$ime.log > /dev/null && ! grep "GRESKA" log/$ime.log > /dev/null
  then
    echo "OK      $ime"
  else
    echo "GRESKA  $ime   (vidi log/$ime.log)"
  fi
done
