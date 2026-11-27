#!/bin/bash
# Calculadora de interés simple: I = (capital * tasa * tiempo) / 100

echo "=== Calculadora de interés simple ==="

read -p "Ingrese el capital (principal): " principal
read -p "Ingrese la tasa de interés anual (%): " tasa
read -p "Ingrese el período de tiempo (años): " tiempo

interes=$(awk -v p="$principal" -v r="$tasa" -v t="$tiempo" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total=$(awk -v p="$principal" -v i="$interes" 'BEGIN { printf "%.2f", p + i }')

echo "Interés simple: $interes"
echo "Monto total: $total"
