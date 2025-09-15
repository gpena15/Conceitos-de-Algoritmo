programa
{
	
	funcao inicio()
	{
		inteiro valor, contPositivo = 0

		escreva ("Digite um numero: ")
		leia (valor)

		enquanto (valor >= 0) {
			contPositivo++
			escreva ("O dobro é ", valor*2)
			escreva ("\nDigite outro numero: ")
			leia (valor)
		}
		escreva (" numeros positivos:", contPositivo)
		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 164; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */