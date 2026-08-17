# Projeto Calculadora — Linux (Bash) + Python

Projeto final que reúne o script de calculadora criado em **Bash** (módulo de Linux) e sua versão equivalente em **Python**.

## 📁 Estrutura do repositório

```
├── calculadora.sh          # Script em Bash (Linux)
├── calculadora.py          # Script em Python
├── codigo_python.ipynb     # Notebook original (Google Colab)
├── comandos_linux.txt      # Comandos utilizados para dar permissão e executar o .sh
└── README.md               # Este arquivo
```

---

## 🐧 Como executar o arquivo `.sh`

1. Clone este repositório e entre na pasta:
   ```bash
   git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
   cd SEU-REPOSITORIO
   ```

2. Dê permissão de execução ao script (dono com leitura/escrita/execução, demais apenas leitura):
   ```bash
   chmod 744 calculadora.sh
   ```

3. Execute o script:
   ```bash
   ./calculadora.sh
   ```

4. Siga as instruções no terminal:
   - Digite o primeiro número
   - Digite o segundo número
   - Escolha a operação (1 = soma, 2 = subtração, 3 = multiplicação, 4 = divisão)

> Os comandos completos utilizados nessa etapa estão documentados em [`comandos_linux.txt`](./comandos_linux.txt).

**Requisito:** o script usa o utilitário `bc` para os cálculos. Caso não esteja instalado:
```bash
sudo apt install bc
```

---

## 🐍 Explicação do código em Python (`calculadora.py`)

O script roda dentro de um laço `while True`, permitindo fazer várias operações seguidas sem precisar reiniciar o programa:

1. **Entrada dos números**: `n1` e `n2` são lidos com `input()` e convertidos para `float`, permitindo casas decimais.

2. **Menu de operações**: exibe as 4 opções disponíveis (soma, subtração, multiplicação, divisão) e lê a escolha do usuário em `opcao`.

3. **Estrutura condicional (`if/elif/else`)**: decide qual operação executar com base em `opcao`:
   - `"1"` → soma (`n1 + n2`)
   - `"2"` → subtração (`n1 - n2`)
   - `"3"` → multiplicação (`n1 * n2`)
   - `"4"` → divisão (`n1 / n2`), com verificação `if n2 != 0` para evitar erro de divisão por zero
   - qualquer outro valor → mensagem de "Opção inválida!"

4. **Continuar ou encerrar**: ao final de cada operação, o programa pergunta `"Deseja fazer outra operação? (s/n)"`. Se a resposta não for `"s"`, o `break` interrompe o laço e o programa é encerrado.

### Como executar

```bash
python3 calculadora.py
```

> Este script foi originalmente desenvolvido e testado no Google Colab (arquivo `codigo_python.ipynb`, também incluso neste repositório).

---

## 🔧 Tecnologias utilizadas

- Bash (Shell Script)
- Python 3
