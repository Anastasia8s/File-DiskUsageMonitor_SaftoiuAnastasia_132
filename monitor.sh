#!/bin/bash

#Tema proiect: File & Disk Usage Monitor
# Student: Saftoiu Anastasia
# Grupa: 132
# Sarcina: Script Bash pentru monitorizarea fisierelor si a discului.

dir_informatii="./informatii"
dir_analizat="${1:-.}"

nume_complet=$(realpath "$dir_analizat")
id_director=$(echo "$nume_complet" | tr '/' '_' )

if [ ! -d "$dir_analizat" ]
   then
    echo ""
    echo "Eroare: Directorul '$dir_analizat' nu exista"
    echo ""
    exit 1
fi

if [ ! -d "$dir_informatii" ]
  then
    mkdir "$dir_informatii"
fi


timp_exact=$(date "+_%y.%m.%d_%H-%M-%S")

df -h "$dir_analizat" > "$dir_informatii/sp_disc_$id_director$timp_exact.txt"

ls -l -R "$dir_analizat" > "$dir_informatii/lista_fis_$id_director$timp_exact.txt"


numar_rapoarte=$(ls "$dir_informatii"/lista_fis_$id_director*.txt 2>/dev/null | wc -l)

if [ "$numar_rapoarte" -lt 2 ]
   then
      echo ""
      echo "Este prima analiza a directorului '$nume_complet'. Nu se pot identifica diferente."
      echo ""
else 

lista_fis_noi=$(ls "$dir_informatii"/lista_fis_$id_director*.txt | tail -n 1)
lista_fis_vechi=$(ls "$dir_informatii"/lista_fis_$id_director*.txt | tail -n 2 | head -n 1)

sp_nou_disc=$(ls "$dir_informatii"/sp_disc_$id_director*.txt | tail -n 1)
sp_vechi_disc=$(ls "$dir_informatii"/sp_disc_$id_director*.txt | tail -n 2 | head -n 1)



dif_disc=$(diff "$sp_vechi_disc" "$sp_nou_disc")

if [ -z "$dif_disc" ]
    then
      echo ""
      echo "Spatiul de pe disc nu s-a modificat" 
      echo ""
else
    echo ""
    echo "Spatiul de pe disc a fost modificat: "
    tail -n 1 "$sp_nou_disc"
    echo ""
fi

dif_fis=$(diff "$lista_fis_vechi" "$lista_fis_noi")
if [ -z "$dif_fis" ]
    then
        echo "Nu a avut loc nici o modificare in lista fisierelor"
        echo ""
else 
   
   echo "Analiza evolutiei fisierelor: "
   echo ""
  echo "Legenda coloanelor: permisiuni | marime | data la care a fost ultima data modificat | denumire "
  echo ""

  diff "$lista_fis_vechi" "$lista_fis_noi" | grep -v '^[0-9]' | \
  awk '{print $1" "$2" "$6" "$7" "$8" "$9" "$10}' | \
  sed 's/^< /fisier sters sau modificat         -> /' | \
  sed 's/^> /fisier nou creat sau doar modificat-> /'
  echo ""
  fi
fi

if [ "$numar_rapoarte" -gt 3 ]
  then
   echo "S-au pastrat ultimele cele mai recente 3 fisiere cu informatii despre '$nume_complet' "
   echo ""
   ls -t "$dir_informatii"/lista_fis_$id_director*.txt | tail -n +4 | xargs rm --
   ls -t "$dir_informatii"/sp_disc_$id_director*.txt | tail -n +4 | xargs rm --
fi











