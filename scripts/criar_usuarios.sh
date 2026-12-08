#!/bin/bash

ARQUIVO="$HOME/Projetos/projetos-iam/dados/usuarios.csv"

tail -n +2 "$ARQUIVO" | while IFS=',' read -r usuario nome grupos; do
    IFS=';' read -ra lista <<< "$grupos"
    for g in "${lista[@]}"; do
        if getent group "$g" > /dev/null; then
            echo "O grupo $g já existe"
        else
            echo "[SIMULACAO] sudo groupadd $g"
        fi
    done 
done
