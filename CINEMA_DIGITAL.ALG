algoritmo "Cinema_Digital"

var
   nome: vetor[1..3] de caractere
   genero: vetor[1..3] de caractere
   horario: vetor[1..3] de caractere
   classificacao: vetor[1..3] de inteiro
   duracao: vetor[1..3] de inteiro
   preco: vetor[1..3] de real

   sala1, sala2, sala3: vetor[1..4,1..5] de inteiro

   opcao, i, j, filme: inteiro
   fileira, assento: inteiro
   reservas, disponiveis: inteiro
   totalReservas, totalDisponiveis: inteiro
   maior, filmeMaior: inteiro
   idade: inteiro

   receita, totalReceita: real
   ocupacao: real
   cadastrado: logico

inicio

   cadastrado <- falso

   para i de 1 ate 4 faca
      para j de 1 ate 5 faca
         sala1[i,j] <- 0
         sala2[i,j] <- 0
         sala3[i,j] <- 0
      fimpara
   fimpara

   repita

      escreval("========== CINEMA DIGITAL ==========")
      escreval("1 - Cadastrar filmes")
      escreval("2 - Listar filmes em cartaz")
      escreval("3 - Reservar ingresso")
      escreval("4 - Cancelar reserva")
      escreval("5 - Consultar mapa de assentos")
      escreval("6 - Consultar dados de um filme")
      escreval("7 - Relatorio financeiro")
      escreval("8 - Sair")
      escreva("Escolha uma opcao: ")
      leia(opcao)

      escolha opcao

         caso 1

            para i de 1 ate 3 faca

               escreval("")
               escreval("CADASTRO DO FILME ", i)

               escreva("Nome: ")
               leia(nome[i])

               escreva("Genero: ")
               leia(genero[i])

               escreva("Duracao em minutos: ")
               leia(duracao[i])

               enquanto duracao[i] <= 0 faca
                  escreval("Duracao invalida!")
                  escreva("Digite novamente: ")
                  leia(duracao[i])
               fimenquanto

               escreva("Classificacao indicativa: ")
               leia(classificacao[i])

               escreva("Horario da sessao: ")
               leia(horario[i])

               escreva("Preco do ingresso: R$ ")
               leia(preco[i])

               enquanto preco[i] < 0 faca
                  escreval("Preco invalido!")
                  escreva("Digite novamente: R$ ")
                  leia(preco[i])
               fimenquanto

            fimpara

            cadastrado <- verdadeiro
            escreval("Filmes cadastrados com sucesso!")

         caso 2

            se cadastrado = falso entao
               escreval("Cadastre os filmes primeiro!")
            senao

               escreval("======= FILMES EM CARTAZ =======")

               para i de 1 ate 3 faca
                  escreval("Codigo: ", i)
                  escreval("Filme: ", nome[i])
                  escreval("Genero: ", genero[i])
                  escreval("Horario: ", horario[i])
                  escreval("Classificacao: ", classificacao[i], " anos")
                  escreval("Preco: R$ ", preco[i])
                  escreval("--------------------------------")
               fimpara

            fimse

         caso 3

            se cadastrado = falso entao
               escreval("Cadastre os filmes primeiro!")
            senao

               escreval("Digite o codigo do filme (1 a 3): ")
               leia(filme)

               se (filme < 1) ou (filme > 3) entao
                  escreval("Codigo de filme invalido!")
               senao

                  escreval("Digite sua idade: ")
                  leia(idade)

                  se idade < classificacao[filme] entao
                     escreval("Idade inferior a classificacao!")
                  senao

                     escreva("Fileira (1 a 4): ")
                     leia(fileira)

                     escreva("Assento (1 a 5): ")
                     leia(assento)

                     se (fileira < 1) ou (fileira > 4) ou (assento < 1) ou (assento > 5) entao
                        escreval("Fileira ou assento invalido!")
                     senao

                        escolha filme

                           caso 1
                              se sala1[fileira,assento] = 0 entao
                                 sala1[fileira,assento] <- 1
                                 escreval("Reserva realizada!")
                                 escreval("Valor: R$ ", preco[filme])
                              senao
                                 escreval("Assento ja reservado!")
                              fimse

                           caso 2
                              se sala2[fileira,assento] = 0 entao
                                 sala2[fileira,assento] <- 1
                                 escreval("Reserva realizada!")
                                 escreval("Valor: R$ ", preco[filme])
                              senao
                                 escreval("Assento ja reservado!")
                              fimse

                           caso 3
                              se sala3[fileira,assento] = 0 entao
                                 sala3[fileira,assento] <- 1
                                 escreval("Reserva realizada!")
                                 escreval("Valor: R$ ", preco[filme])
                              senao
                                 escreval("Assento ja reservado!")
                              fimse

                        fimescolha

                     fimse
                  fimse
               fimse
            fimse

         caso 4

            se cadastrado = falso entao
               escreval("Cadastre os filmes primeiro!")
            senao

               escreva("Codigo do filme: ")
               leia(filme)

               se (filme < 1) ou (filme > 3) entao
                  escreval("Codigo invalido!")
               senao

                  escreva("Fileira: ")
                  leia(fileira)

                  escreva("Assento: ")
                  leia(assento)

                  se (fileira < 1) ou (fileira > 4) ou (assento < 1) ou (assento > 5) entao
                     escreval("Assento invalido!")
                  senao

                     escolha filme

                        caso 1
                           se sala1[fileira,assento] = 1 entao
                              sala1[fileira,assento] <- 0
                              escreval("Reserva cancelada!")
                           senao
                              escreval("Assento nao esta reservado!")
                           fimse

                        caso 2
                           se sala2[fileira,assento] = 1 entao
                              sala2[fileira,assento] <- 0
                              escreval("Reserva cancelada!")
                           senao
                              escreval("Assento nao esta reservado!")
                           fimse

                        caso 3
                           se sala3[fileira,assento] = 1 entao
                              sala3[fileira,assento] <- 0
                              escreval("Reserva cancelada!")
                           senao
                              escreval("Assento nao esta reservado!")
                           fimse

                     fimescolha

                  fimse
               fimse
            fimse

         caso 5

            se cadastrado = falso entao
               escreval("Cadastre os filmes primeiro!")
            senao

               escreva("Codigo do filme: ")
               leia(filme)

               se (filme < 1) ou (filme > 3) entao
                  escreval("Codigo invalido!")
               senao

                  escreval("MAPA DE ASSENTOS - ", nome[filme])
                  escreval("0 = Disponivel | 1 = Reservado")

                  para i de 1 ate 4 faca
                     para j de 1 ate 5 faca

                        escolha filme
                           caso 1
                              escreva(sala1[i,j], " ")
                           caso 2
                              escreva(sala2[i,j], " ")
                           caso 3
                              escreva(sala3[i,j], " ")
                        fimescolha

                     fimpara
                     escreval("")
                  fimpara

               fimse
            fimse

         caso 6

            se cadastrado = falso entao
               escreval("Cadastre os filmes primeiro!")
            senao

               escreva("Digite o codigo do filme: ")
               leia(filme)

               se (filme < 1) ou (filme > 3) entao
                  escreval("Codigo invalido!")
               senao

                  escreval("======= DADOS DO FILME =======")
                  escreval("Nome: ", nome[filme])
                  escreval("Genero: ", genero[filme])
                  escreval("Duracao: ", duracao[filme], " minutos")
                  escreval("Classificacao: ", classificacao[filme])
                  escreval("Horario: ", horario[filme])
                  escreval("Preco: R$ ", preco[filme])

               fimse
            fimse

         caso 7

            se cadastrado = falso entao
               escreval("Cadastre os filmes primeiro!")
            senao

               totalReservas <- 0
               totalDisponiveis <- 0
               totalReceita <- 0
               maior <- -1

               escreval("======= RELATORIO FINANCEIRO =======")

               para filme de 1 ate 3 faca

                  reservas <- 0

                  para i de 1 ate 4 faca
                     para j de 1 ate 5 faca

                        escolha filme

                           caso 1
                              se sala1[i,j] = 1 entao
                                 reservas <- reservas + 1
                              fimse

                           caso 2
                              se sala2[i,j] = 1 entao
                                 reservas <- reservas + 1
                              fimse

                           caso 3
                              se sala3[i,j] = 1 entao
                                 reservas <- reservas + 1
                              fimse

                        fimescolha

                     fimpara
                  fimpara

                  disponiveis <- 20 - reservas
                  receita <- reservas * preco[filme]

                  ocupacao <- (reservas / 20) * 100

                  escreval("")
                  escreval("Filme: ", nome[filme])
                  escreval("Reservas ativas: ", reservas)
                  escreval("Assentos disponiveis: ", disponiveis)
                  escreval("Ocupacao: ", ocupacao, "%")
                  escreval("Receita: R$ ", receita)

                  totalReservas <- totalReservas + reservas
                  totalDisponiveis <- totalDisponiveis + disponiveis
                  totalReceita <- totalReceita + receita

                  se reservas > maior entao
                     maior <- reservas
                     filmeMaior <- filme
                  fimse

               fimpara

               escreval("")
               escreval("======= RESULTADO GERAL =======")
               escreval("Total de reservas: ", totalReservas)
               escreval("Total de lugares disponiveis: ", totalDisponiveis)
               escreval("Receita total: R$ ", totalReceita)

               escreval("Filme mais procurado: ", nome[filmeMaior])
               escreval("Quantidade de reservas: ", maior)

            fimse

         caso 8

            escreval("Sistema encerrado. Obrigado!")

         outrocaso
            escreval("Opcao invalida!")

      fimescolha

      escreval("")

   ate opcao = 8

fimalgoritmo