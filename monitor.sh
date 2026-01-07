#!/bin/bash

#Tema proiect: File & Disk Usage Monitor
# Student: Saftoiu Anastasia
# Grupa: 132
# Sarcina: Script Bash pentru monitorizarea fisierelor si a discului.

dir_informatii="./informatii"
dir_analizat="."

if [ ! -d "$dir_informatii" ]
  then
    mkdir "$dir_informatii"
fi


timp_exact=$(date "+%Y-%m-%d_%H-%M-%S")

df -h "$dir_analizat" > "$dir_informatii/spatiu_disc_$timp_exact.txt"

ls -l -R "$dir_analizat" > "$dir_informatii/lista_fisierelor_$timp_exact.txt"
