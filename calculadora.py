while True:
    print("\n=== Calculadora Simples ===")

    # Recebe dois números do usuário
    n1 = float(input("Digite o primeiro número: "))
    n2 = float(input("Digite o segundo número: "))

    # Menu de operações
    print("\nEscolha a operação:")
    print("1 - Soma")
    print("2 - Subtração")
    print("3 - Multiplicação")
    print("4 - Divisão")

    opcao = input("Digite o número da operação desejada: ")

    # Condicionais para decidir a operação
    if opcao == "1":
        resultado = n1 + n2
        print(f"\nResultado da soma: {resultado}")

    elif opcao == "2":
        resultado = n1 - n2
        print(f"\nResultado da subtração: {resultado}")

    elif opcao == "3":
        resultado = n1 * n2
        print(f"\nResultado da multiplicação: {resultado}")

    elif opcao == "4":
        if n2 != 0:
            resultado = n1 / n2
            print(f"\nResultado da divisão: {resultado}")
        else:
            print("\nErro: divisão por zero não é permitida.")

    else:
        print("\nOpção inválida!")

    # Pergunta se o usuário quer continuar
    continuar = input("\nDeseja fazer outra operação? (s/n): ").lower()
    if continuar != "s":
        print("\nEncerrando calculadora...")
        break
