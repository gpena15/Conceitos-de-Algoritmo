programa
{
	funcao inteiro entrada(){
		inteiro qtd
		escreva("Digite a quantidade de cris que o grilo fez: ")
		leia(qtd)
		retorne qtd
		}

	funcao fazCriCri (inteiro q){
		inteiro i
		para(i = 0; i < q; i++){
			escreva("\n Cri Cri")
			}
		}	
	
	funcao inicio()
	{
		inteiro quantidade
		quantidade = entrada()
		fazCriCri(quantidade)
		
		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 193; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */