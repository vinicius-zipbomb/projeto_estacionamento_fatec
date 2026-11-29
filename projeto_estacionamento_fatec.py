# algoritmo "Projeto Final - Grupo 2"
# Tema: Estacionamento da FATEC
# Integrantes:
#    Isabela Martins Novaes
#    Raphael Prado Artese
#    Vinicius Inacio Prado
# Vídeo: xxx
#
#
#                                       PROJETO: Estacionamento da FATEC
#
# Linhas (turnos): Manhã, Tarde, Noite
# Colunas (dias): Seg, Ter, Qua, Qui, Sex
# Cada célula: carros de cada turno em cada dia
# 
# Regra A — Estacionamento quase lotado
# O estacionamento tem 120 vagas. Encontre as células com mais de 90% das vagas ocupadas, ou seja, mais de 108 carros.
#
# Condição	valor > 108
# Exemplo	Manhã, Sex = 115 → entra  ·  Manhã, Seg = 88 → não entra
# O programa mostra	Manhã, Sex: 115 carros … e no final Total: N

# Regra A — Estacionamento quase lotado
# O estacionamento tem 120 vagas. Encontre as células com mais de 90% das vagas ocupadas, ou seja, mais de 108 carros.
#
# Condição	valor > 108
# Exemplo	Manhã, Sex = 115 → entra  ·  Manhã, Seg = 88 → não entra
# O programa mostra	Manhã, Sex: 115 carros … e no final Total: N
# Regra B — Queda de um dia para o outro
# Encontre, em cada turno, os dias em que entraram menos carros do que no dia anterior.
#
# Condição	atual < anterior
# atual = a célula da coluna que está sendo visitada · anterior = a célula à esquerda dela, na mesma linha
# Exemplo	Manhã: Seg = 88, Ter = 79 → entra  ·  Manhã: Ter = 79, Qua = 89 → não entra
# O programa mostra	Manhã: queda de Seg (88) para Ter (79) … e no final Total: N
#Dados de teste (use no teste de mesa e no vídeo):
#
# Seg	Ter	Qua	Qui	Sex
# Manhã	88	79	89	103	115
# Tarde	85	85	109	118	67
#Noite	76	74	115	117	80