programa
{
    funcao inicio()
    {
        inteiro placarX = 0, placarO = 0, partidas = 0, velhas = 0
        inteiro opcao = 0

        enquanto (opcao != 3)
        {
            escreva("\n--- JOGO DA VELHA ---\n")
            escreva("1 - Jogar\n")
            escreva("2 - Ver placar de vencedores X e O\n")
            escreva("3 - Sair do programa\n")
            escreva("Escolha uma opção: ")
            leia(opcao)

            se (opcao == 1)
            {
                vetor inteiro resultado[4]
                resultado = jogar()

                placarX = placarX + resultado[0]
                placarO = placarO + resultado[1]
                partidas = partidas + resultado[2]
                velhas = velhas + resultado[3]
            }
            senao se (opcao == 2)
            {
                escreva("\nPlacar:\n")
                escreva("Jogador X: ", placarX, " vitórias\n")
                escreva("Jogador O: ", placarO, " vitórias\n")
            }
        }

        escreva("\nPrograma encerrado!\n")
        escreva("Total de partidas jogadas: ", partidas, "\n")
        escreva("Total de partidas empatadas (velha): ", velhas, "\n")
    }

    funcao vetor inteiro jogar()
    {
        caractere tabuleiro[3][3]
        inteiro linha, coluna, jogadas = 0
        caractere jogador = 'X'
        logico venceu = falso

        vetor inteiro resultado[4]
        resultado[0] = 0
        resultado[1] = 0
        resultado[2] = 0
        resultado[3] = 0

        para (linha = 0; linha < 3; linha++)
        {
            para (coluna = 0; coluna < 3; coluna++)
            {
                tabuleiro[linha][coluna] = '-'
            }
        }

        funcao mostrarTabuleiro()
        {
            inteiro i, j
            escreva("\nTabuleiro:\n")
            para (i = 0; i < 3; i++)
            {
                para (j = 0; j < 3; j++)
                {
                    escreva(tabuleiro[i][j], " ")
                }
                escreva("\n")
            }
        }

        funcao logico verificarVencedor(caractere jogador)
        {
            inteiro i

            para (i = 0; i < 3; i++)
            {
                se (tabuleiro[i][0] == jogador && tabuleiro[i][1] == jogador && tabuleiro[i][2] == jogador)
                    retorne verdadeiro
                se (tabuleiro[0][i] == jogador && tabuleiro[1][i] == jogador && tabuleiro[2][i] == jogador)
                    retorne verdadeiro
            }

            se (tabuleiro[0][0] == jogador && tabuleiro[1][1] == jogador && tabuleiro[2][2] == jogador)
                retorne verdadeiro
            se (tabuleiro[0][2] == jogador && tabuleiro[1][1] == jogador && tabuleiro[2][0] == jogador)
                retorne verdadeiro

            retorne falso
        }

        enquanto (jogadas < 9 && venceu == falso)
        {
            mostrarTabuleiro()
            escreva("Jogador ", jogador, ", informe linha (0-2): ")
            leia(linha)
            escreva("Jogador ", jogador, ", informe coluna (0-2): ")
            leia(coluna)

            se (linha >= 0 && linha < 3 && coluna >= 0 && coluna < 3 && tabuleiro[linha][coluna] == '-')
            {
                tabuleiro[linha][coluna] = jogador
                jogadas++

                venceu = verificarVencedor(jogador)

                se (venceu)
                {
                    escreva("\nJogador ", jogador, " venceu!\n")
                    se (jogador == 'X')
                        resultado[0] = 1
                    senao
                        resultado[1] = 1
                }
                senao
                {
                    se (jogador == 'X')
                        jogador = 'O'
                    senao
                        jogador = 'X'
                }
            }
            senao
            {
                escreva("Jogada inválida! Tente novamente.\n")
            }
        }

        se (venceu == falso)
        {
            escreva("\nDeu velha! Empate.\n")
            resultado[3] = 1
        }

        resultado[2] = 1
        retorne resultado
    }
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 4121; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */