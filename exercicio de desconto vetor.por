programa
{
	
	funcao inicio()
	{
		real precoProdutos[8], desconto = 0.0
		inteiro i 


		para(i = 0; i < 8; i++){
			escreva("Digite o preço do Produto: ")
			leia(precoProdutos[i])
			
			} 
		para(i = 0; i < 8; i++){
				se(precoProdutos[i] <= 50){
					desconto = precoProdutos[i] * 0.95

					escreva("\nProduto com desconto de 5%: ", desconto)
					
					}
					senao{
						se(precoProdutos[i] > 50){
							desconto = precoProdutos[i] * 0.93

							escreva("\nProduto com desconto de 7%: ", desconto)
							}
						}
					
					
				}
		
	}
}
/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 514; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = {precoProdutos, 6, 7, 13};
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */