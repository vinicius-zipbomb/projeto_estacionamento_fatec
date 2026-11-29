algoritmo "Projeto Final - Grupo 2"
// Tema: Estacionamento da FATEC
// Integrantes:
//    Isabela Martins Novaes
//    Raphael Prado Artese
//    Vinicius Inacio Prado
// Vídeo: xxx
 
var
    tab: vetor [1..3, 1..5] de inteiro
    turno: vetor [1..3] de caractere
    dia: vetor[1..5] de caractere
    lista: vetor[1..15] de inteiro
    lin, col, x, y, menu, soma, maior_matriz, menor_matriz, maiorlinha, maiorcoluna, menorlinha, menorcoluna: inteiro
 
inicio
//--------------------- NOMES DO TEMA ---------------------
turno[1] <- "Manhã"
turno[2] <- "Tarde"
turno[3] <- "Noite"
dia[1] <- "Seg"
dia[2] <- "Ter"
dia[3] <- "Qua"
dia[4] <- "Qui"
dia[5] <- "Sex"
 
// Leitura da Matriz
para lin de 1 ate 3 faca
    para col de 1 ate 5 faca
        x <- aleatorio(100,120) // apenas para input rapido de teste, VScode = aleatorio() -- VisuaAlg = randi()
        escreva("Carros - ", turno[lin], ", ", dia[col], ": ", x)
        tab[lin, col] <- x
        // leia(x //menu)  // apenas para visualizar o resultado do aleatorio
    fimpara
fimpara
 
// Menu
menu <- -1
limpatela
enquanto menu <> 0 faca
    escreval ()
    escreval ("MENU")
    escreval ("1 - Mostrar a matriz")
    escreval ("2 - Alterar um valor")
    escreval ("3 - Totais por linha e por coluna")
    escreval ("4 - Maior e menor valor")
    escreval ("5 - Regra A")
    escreval ("6 - Regra B")
    escreval ("0 - SAIR")
    escreva ("Opção: ")
    leia (menu)
 
    // Opção 1 - Mostrar a matriz
    se menu = 1 entao
        escreval()
        escreval("MATRIZ CARROS ESTACIONADOS")
        escreval()
        escreval("       Seg  Ter  Qua  Qui  Sex")
        para lin de 1 ate 3 faca
            escreva(turno[lin], " ")
            para col de 1 ate 5 faca
                escreva(" [", tab[lin,col], "]")
            fimpara
            escreval ("")
        fimpara
    fimse
 
    // Opção 2 - Alterar um valor
    se menu = 2 entao
        escreval()
        escreval("FUNÇÃO - ALTERAR VALOR:")
        escreval()
        escreva("Digite o turno, sendo, 1 = Manhã, 2 = Tarde, 3 = Noite (1-3): ")
        leia(lin)
        enquanto lin < 1 ou lin > 3 faca // validação da linha
            limpatela
            escreval()
            escreval("Turno inválido! Digite novamente.")
            escreva("Digite o turno, sendo, 1 = Manhã, 2 = Tarde, 3 = Noite (1-3): ")
            leia(lin)
        fimenquanto

        escreval()
        escreva("Digite o dia, sendo, 1 = Seg, 2 = Ter, 3 = Qua, 4 = Qui, 5 = Sex (1-5): ")
        leia(col)
       
        enquanto col < 1 ou col > 5 faca // validação da coluna
            limpatela
            escreval()
            escreval("Dia inválido! Digite novamente.")
            escreva("Digite o dia, sendo, 1 = Seg, 2 = Ter, 3 = Qua, 4 = Qui, 5 = Sex (1-5): ")
            leia(col)
        fimenquanto

        escreval()
        escreval("Turno ", turno[lin], " e Dia ", dia[col], " selecionados.")
        escreval()
        escreva("Digite o novo valor para alterar: ")
        leia(x)
 
        enquanto x < 0 ou x > 200 faca // validação do valor
            limpatela
            escreval()
            escreval("Valor inválida! Digite novamente.")
            escreva("Digite o novo valor: ")
            leia(x)
        fimenquanto

        escreval()
        escreval("Valor alterado: [", tab[lin,col], "] para [", x, "]")
        tab[lin,col] <- x

    fimse
 
 
    // Opção 3 - Totais por linha e coluna
    se menu = 3 entao
        escreval()
        escreval("TOTAIS POR TURNO E DIA:")
        escreval()
        escreval("Total por turno:")
        para lin de 1 ate 3 faca
            soma <- 0
            para col de 1 ate 5 faca
                x <- tab[lin, col]
                soma <- soma + x
            fimpara
            escreval (" ", turno[lin], ": ", soma, " carros.")
        fimpara
        escreval()
        escreval("Total por dia:")
        para col de 1 ate 5 faca
            soma <- 0
            para lin de 1 ate 3 faca
                x <- tab[lin,col]
                soma <- soma + x
            fimpara
        escreval (" ", dia[col], ": ", soma, " carros.")
        fimpara
    fimse
 
    //Opção 4 - Maior e menor valor
    se menu = 4 entao
        // Definindo um inicio para comparação
        maior_matriz <- tab[1,1]
        maiorlinha <- 1
        maiorcoluna <- 1
        menor_matriz <- tab[1,1]
        menorlinha <- 1
        menorcoluna <- 1
        // Corre a matriz para encontrar o maior e menor valor
        para lin de 1 ate 3 faca
            para col de 1 ate 5 faca
            // verifica o maior numero da matriz
                se maior_matriz < tab[lin,col] entao
                    maior_matriz <- tab[lin,col]
                    // quarda a localização da matriz nas variaveis
                    maiorlinha <- lin
                    maiorcoluna <- col
                senao
                    // verifica o empate do menor numero e retorna o primeiro que aparece ou seja não faça nada
                    se maior_matriz = tab[lin,col] entao
                    fimse             
                fimse
 
            // veficia o menor numero da matriz
                se menor_matriz > tab[lin,col] entao
                    menor_matriz <- tab[lin,col]
                    // quarda a localização da matriz nas variaveis
                    menorlinha <- lin
                    menorcoluna <- col
                senao
                    // verifica o empate do menor numero e retorna o primeiro que aparece ou seja não faça nada
                    se menor_matriz = tab[lin,col] entao
                    fimse
                fimse
                
            fimpara
        fimpara
        escreval()
        escreval("TOTAIS DA SEMANA:")
        escreval("Maior volume de carros foi ", maior_matriz, " no dia ", dia[maiorcoluna], "-", maiorcoluna, " no turno da ", turno[maiorlinha], "-", maiorlinha)
        escreval("Menor volume de carros foi ", menor_matriz, " no dia ", dia[menorcoluna], "-", menorcoluna, " no turno da ", turno[menorlinha], "-", menorlinha)
    fimse
 
    // Opção 5 - Regra A: mostrar celular maior que 108 e mostrar dia e turno
    se menu = 5 entao
       contador <- 0 // zera contador
       // Percorre a matriz para encontrar os valores maiores que 108 e guarda em uma lista
       para lin de 1 ate 3 faca
            para col de 1 ate 5 faca
                se tab[lin,col] > 108 entao
                    lista[contador] <- dia[col] + " de " + turno[lin] + " com " + tab[lin,col] + " carros"
                    contador <- contador + 1  
                fimse
            fimpara
        fimpara
        escreval()
        escreval("LISTA DE DIAS E TURNOS COM VOLUME DE CARROS MAIOR QUE 108:")
        para lin de 0 ate contador-1 faca
            escreval(lista[lin])
        fimpara
        escreval("TOTAL: ", contador)
    fimse

    // Opção 6 - Regra B: Encontre, em cada turno, os dias em que entraram menos carros do que no dia anterior.
    se menu = 6 entao
       contador <- 0 // zera contador
       x <- 0 // zera x
       y <- 0 // zera y
       // Percorre a matriz para fazer a condição e guarda em uma lista
       para lin de 1 ate 3 faca
            para col de 1 ate 5 faca
                // Garante a volta para o início da semana
                se col < 5 entao
                    x <- col + 1
                    y <- lin
                senao
                    x <- 1
                    y <- lin + 1
                fimse

                // compara o dia atual com o próximo dia de forma circular por toda matriz
                se y <= 3 entao
                    se tab[lin,col] > tab[y, x] entao
                        lista[contador] <- turno[lin]+": queda de "+dia[col]+" ("+ tab[lin,col]+") "+"para "+dia[x]+" ("+ tab[y,x]+")"
                        contador <- contador + 1
                    fimse
                senao // garante que indice passe do estabelecido no vetor tab[]
                    se tab[lin,col] > tab[1, x] entao
                        lista[contador] <- turno[lin]+": queda de "+dia[col]+" ("+ tab[lin,col]+") "+"para "+dia[x]+" ("+ tab[1,x]+")"
                        contador <- contador + 1
                    fimse
                fimse
            fimpara
        fimpara
        escreval()
        escreval("LISTA DE DIAS COM QUEDA DE VOLUME DE CARROS EM RELAÇÃO AO DIA ANTERIOR:")
        para lin de 0 ate contador-1 faca
            escreval(lista[lin])
        fimpara
        escreval("TOTAL: ", contador)

    fimse

    // Verifica opção inválida
    se menu < 0 ou menu > 6 entao
        escreval("Opção inválida")
        menu <- -1 // força a repetição do menu
    fimse
 
fimenquanto

escreval("Programa encerrado.")
 
fimalgoritmo