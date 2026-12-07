#!/bin/bash

ARQUIVO="$HOME/Projetos/projetos-iam/dados/usuarios.csv"

tail -n +2 "$ARQUIVO" | while IFS=',' read -r usuario nome grupos; do
    echo "Usuário: $usuario | Nome: $nome | Grupos: $grupos" 
done
