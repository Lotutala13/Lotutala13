algoritmo "PosicaoInsercao"
var
   v: vetor[1..10] de inteiro
   i, valor, posicao: inteiro
// Função para encontrar posição de inserção
funcao posicaoInserir(v: vetor[1..10] de inteiro, valorBuscado: inteiro)
var
   i: inteiro
inicio
   para i de 1 ate 10 faca
      se valorBuscado < v[i] entao
         retorne i
      fimse
   fimpara
   retorne 11
fimfuncao
inicio
// Entrada do vetor ordenado
escreval("Digite os valores do vetor em ordem crescente:")
para i de 1 ate 10 faca
   escreva("Valor ", i, ": ")
   leia(v[i])
fimpara
// Valor a inserir
escreva("Digite o valor que deseja inserir: ")
leia(valor)
posicao <- posicaoInserir(v, valor)
escreval("O valor deve ser inserido na posição: ", posicao)
fimalgoritmo
