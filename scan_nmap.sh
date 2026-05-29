#!/bin/bash

INPUT_FILE="$1"
OUTPUT_DIR="resultados_nmap"
DATA=$(date +%F_%H-%M-%S)

if [ -z "$INPUT_FILE" ]; then
    echo "Uso: $0 lista.txt"
    exit 1
fi

if [ ! -f "$INPUT_FILE" ]; then
    echo "Erro: o ficheiro '$INPUT_FILE' não existe."
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

while IFS= read -r alvo || [ -n "$alvo" ]; do
    alvo=$(echo "$alvo" | xargs)

    if [ -z "$alvo" ]; then
        continue
    fi

    nome_ficheiro=$(echo "$alvo" | sed 's#[/: ]#_#g')
    saida="$OUTPUT_DIR/${nome_ficheiro}_${DATA}.txt"

    echo "A processar: $alvo"
    nmap "$alvo" > "$saida"
done < "$INPUT_FILE"

echo "Scans concluídos. Resultados guardados em '$OUTPUT_DIR'."
