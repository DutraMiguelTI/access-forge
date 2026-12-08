#!/bin/bash

ARQUIVO="$HOME/Projetos/projetos-iam/dados/usuarios.csv"

tail -n +2 "$ARQUIVO" | while IFS=',' read -r usuario nome grupos; do

    if getent passwd "$usuario" > /dev/null; then 
        echo "O usuário $usuario já existe"
        continue
    fi 

    IFS=';' read -ra lista <<< "$grupos"
    for g in "${lista[@]}"; do
        if getent group "$g" > /dev/null; then
            echo "O grupo $g já existe"
        else
            echo "Criando o grupo $g"
        fi
    done 

    grupo_virgula="${grupos//;/,}"
    echo "[SIMULAÇÃO] sudo useradd -m -s /bin/bash -c \"$nome\" -G $grupo_virgula $usuario"

done

