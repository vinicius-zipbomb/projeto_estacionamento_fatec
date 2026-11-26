algoritmo "Projeto Final - Grupo 2"
// Tema: Estacionamento da FATEC
// Integrantes:
//    Isabela Martins Novaes
//    Raphael Prado Artese
//    Vinicius Inacio Prado
// Vídeo: xxx

var

    m: vetor [1..3, 1..5] de inteiro
    turno: vetor [1..3] de caractere
    dia: vetor[1..5] de caractere
    lin, col, x, menu : inteiro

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
        escreva ("Carros - ", turno[lin], ", ", dia[col], ": ")
        leia (x)
        m[lin, col] <- x
    fimpara
fimpara

// Menu

menu <- -1
enquanto menu <> 0 faca
    escreval ("MENU")
    escreval ("1 - Mostrar a matriz")
    escreval ("2 - Alterar um valor")
    escreval ("3 - Totais por linha e por coluna")
    escreval ("4 - Maior e menor valor")
    escreval ("5 - Regra A")
    escreval ("6 - Regra B")
    escreval ("0 - SAIR")
    escreval ("Opção: ")
    leia (menu)

fimenquanto
fimalgoritmo
