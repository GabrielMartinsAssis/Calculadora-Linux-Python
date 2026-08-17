#!/bin/bash
# calculadora.sh - Script simples de calculadora
# Realiza operações básicas: soma, subtração, multiplicação e divisão

echo "===== Calculadora Simples ====="
read -p "Digite o primeiro número: " num1
read -p "Digite o segundo número: " num2

echo "Escolha a operação:"
echo "1) Soma (+)"
echo "2) Subtração (-)"
echo "3) Multiplicação (*)"
echo "4) Divisão (/)"
read -p "Opção: " opcao

case $opcao in
    1)
        resultado=$(echo "$num1 + $num2" | bc)
        echo "Resultado: $num1 + $num2 = $resultado"
        ;;
    2)
        resultado=$(echo "$num1 - $num2" | bc)
        echo "Resultado: $num1 - $num2 = $resultado"
        ;;
    3)
        resultado=$(echo "$num1 * $num2" | bc)
        echo "Resultado: $num1 * $num2 = $resultado"
        ;;
    4)
        if [ "$num2" == "0" ]; then
            echo "Erro: divisão por zero não é permitida."
        else
            resultado=$(echo "scale=2; $num1 / $num2" | bc)
            echo "Resultado: $num1 / $num2 = $resultado"
        fi
        ;;
    *)
        echo "Opção inválida!"
        ;;
esac
