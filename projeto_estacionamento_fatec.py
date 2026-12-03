# algoritmo "Projeto Final - Grupo 2"
# Tema: Estacionamento da FATEC
# Integrantes:
#    Isabela Martins Novaes
#    Raphael Prado Arteif
#    Vinicius Inacio Prado
# Vídeo: https://youtu.be/D_-TXVRui_0
 
# var
import random
tab = [[0 for _ in range(5)] for _ in range(3)] # [1..3, 1..5] de inteiro
turno = ["Manhã", "Tarde", "Noite"] # [1..3] de caractere
dia = ["Seg", "Ter", "Qua", "Qui", "Sex"] # [1..5] de caractere
lista = [""] * 15 # [1..15] de caractere  

 
# inicio
# Leitura da Matriz
for lin in range(3):
    for col in range(5):
        # x = int(random.randint(100, 120)) # apenas for input rapido de teste, VScode = aleatorio() -- VisuaAlg = randi()
        # print(f"Carros - {turno[lin]}, {dia[col]}: {x}")
        x = int(input(f"Carros - {turno[lin]}, {dia[col]}: "))
        tab[lin][col] = x

 
# Menu
menu = -1
while menu != 0:
    print ()
    print ("MENU")
    print ("1 - Mostrar a matriz")
    print ("2 - Alterar um valor")
    print ("3 - Totais por linha e por coluna")
    print ("4 - Maior e menor valor")
    print ("5 - Regra A")
    print ("6 - Regra B")
    print ("0 - SAIR")
    menu = int(input("Opção: "))
 
    # Opção 1 - Mostrar a matriz
    if menu == 1:
        print("\nMATRIZ CARROS ESTACIONADOS\n")
        print("       Seg   Ter   Qua   Qui   Sex")
        for lin in range(3):
            print(f"{turno[lin]} ", end="")
            for col in range(5):
                print(f"[{tab[lin][col]}] ", end="")
            print()
    
    # Opção 2 - Alterar um valor
    elif menu == 2:
        print("\nFUNÇÃO - ALTERAR VALOR:\n")
        lin = int(input("Digite o turno, sendo 1 = Manhã, 2 = Tarde, 3 = Noite (1-3): "))

        # validação da linha
        while lin < 1 or lin > 3: 
            print("\nTurno inválido! Digite novamente.")
            lin = int(input("Digite o turno, sendo 1 = Manhã, 2 = Tarde, 3 = Noite (1-3): "))
        
        col = int(input("\nDigite o dia, sendo 1 = Seg, 2 = Ter, 3 = Qua, 4 = Qui, 5 = Sex (1-5): "))

        # validação da coluna
        while col < 1 or col > 5:
            print("\nDia inválido! Digite novamente.\n")
            col = int(input("Digite o dia, sendo 1 = Seg, 2 = Ter, 3 = Qua, 4 = Qui, 5 = Sex (1-5): "))

        # Ajustando os índices para acessar a matriz corretamente
        lin = lin - 1
        col = col - 1

        print(f"\nTurno {turno[lin]} e Dia {dia[col]} selecionados!\n")
        x = int(input("Digite o novo valor para alterar: "))

        # validação do valor
        while x < 0 or x > 120: 
            print("\nValor acima do limite do estacionamento! Digite novamente.\n")
            x = int(input("Digite novamente: "))
        
        print(f"\nValor alterado: [{tab[lin][col]}] para [{x}]")
        tab[lin][col] = x

    # Opção 3 - Totais por linha e por coluna
    elif menu == 3:
        print("\nTOTAIS POR TURNO E DIA:\n")
        print("Total por turno:")
        for lin in range(3):
            soma = 0
            x = 0
            for col in range(5):
                x = tab[lin][col]
                soma = soma + x
            print(f"{turno[lin]}: {soma} carros.")
    
    
        print("\nTotal por dia:")
        for col in range(5):
            soma = 0
            x = 0
            for lin in range(3):
                x = tab[lin][col]
                soma = soma + x
            print(f"{dia[col]}: {soma} carros.")

    # Opção 4 - Maior e menor valor
    elif menu == 4:
        # Definindo um inicio para comparação
        maior_matriz = tab[0][0]
        maiorlinha = 0
        maiorcoluna = 0
        menor_matriz = tab[0][0]
        menorlinha = 0
        menorcoluna = 0
        # Corre a matriz para encontrar o maior e menor valor
        for lin in range(3):
            for col in range(5):
            # verifica o maior numero da matriz
                if maior_matriz < tab[lin][col]:
                    maior_matriz = tab[lin][col]
                    # guarda a localização da matriz nas variaveis
                    maiorlinha = lin
                    maiorcoluna = col
                else:
                    # verifica o empate do menor numero e retorna o primeiro que aparece ou seja não faça nada
                    if maior_matriz == tab[lin][col]:
                        pass
            # verifica o menor numero da matriz
                if menor_matriz > tab[lin][col]:
                    menor_matriz = tab[lin][col]
                    # guarda a localização da matriz nas variaveis
                    menorlinha = lin
                    menorcoluna = col
                else:
                    # verifica o empate do menor numero e retorna o primeiro que aparece ou seja não faça nada
                    if menor_matriz == tab[lin][col]:
                        pass
                
        print("\nTOTAIS DA SEMANA:")
        print(f"Maior volume de carros foi {maior_matriz} no dia de {dia[maiorcoluna]}({maiorcoluna}) no turno da {turno[maiorlinha]}({maiorlinha})")
        print(f"Menor volume de carros foi {menor_matriz} no dia de {dia[menorcoluna]}({menorcoluna}) no turno da {turno[menorlinha]}({menorlinha})")

    # Opção 5 - Regra A: mostrar celular maior que 108 e mostrar dia e turno
    elif menu == 5:
        contador = 0
        # Percorre a matriz para encontrar os valores maiores que 108 e guarda em uma lista
        for lin in range(3):
            for col in range(5):
                if tab[lin][col] > 108:
                    lista[contador] = f"{dia[col]} de {turno[lin]} com {tab[lin][col]} carros"
                    contador += 1
        # mostrar a quantidade correta de elementos na lista
        print("\nLISTA DE DIAS E TURNOS COM VOLUME DE CARROS MAIOR QUE 108:")
        for lin in range(contador):
            print(lista[lin])
        print(f"TOTAL: {contador}")

    ## Opção 6 - Regra B: Encontre, em cada turno, os dias em que entraram menos carros do que no dia anterior.
    elif menu == 6:
        contador = 0 
        # Percorre a matriz para fazer a condição e guarda em uma lista
        for lin in range(3):
            for col in range(1, 5):  # começa do dia 2, visto que não temos o indice 0 para comparar com a segunda-feira
                if tab[lin][col] < tab[lin][col-1]:
                        lista[contador] = f"{turno[lin]}: queda de {dia[col-1]} ({tab[lin][col-1]}) para {dia[col]} ({tab[lin][col]})"
                        contador += 1
                else:
                    pass
        
        print("\nLISTA DE DIAS COM QUEDA DE VOLUME DE CARROS EM RELAÇÃO AO DIA ANTERIOR:")
        for lin in range(contador):
            print(lista[lin])
        print(f"TOTAL: {contador}")

    # Verifica opção inválida
    elif menu < 0 or menu > 6:
        print("Opção inválida")
        menu = -1  # força a repetição do menu

print("\nPrograma encerrado.")
 
    