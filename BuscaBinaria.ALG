
algoritmo "BuscaBinariaComDuplicatas"
var
   vector: vetor[1..10] de inteiro
   i, valor, posicao: inteiro
// Função de busca binária
funcao buscaBinaria(v: vetor[1..10] de inteiro, valorBuscado: inteiro): inteiro
var
   inicio, fim, meio: inteiro
inicio
   inicio <- 1
   fim <- 10
   enquanto inicio <= fim faca
      meio <- (inicio + fim) div 2
      se v[meio] = valorBuscado entao
         retorne meio
      senao
         se v[meio] < valorBuscado entao
            inicio <- meio + 1
         senao
            fim <- meio - 1
         fimse
      fimse
   fimenquanto
   retorne -1
fimfuncao
inicio
// Entrada do vetor ordenado
escreval("Digite os valores do vetor em ordem crescente:")
para i de 1 ate 10 faca
   escreva("Valor ", i, ": ")
   leia(v[i])
fimpara
// Valor procurado
escreva("Digite o valor a buscar: ")
leia(valor)
// Busca binária
posicao <- buscaBinaria(vector, valor)
se posicao <> -1 entao
   escreval("Ocorrências encontradas nas posições:")
   // esquerda
   i <- posicao
   repita
      se vector[i] = valor entao
         escreval(i)
         i <- i - 1
      fimse
   ate i < 1 ou vector[i] <> valor
   // direita
   i <- posicao + 1
   repita
      se i <= 10 e vector[i] = valor entao
         escreval(i)
         i <- i + 1
      fimse
   ate i > 10 ou vector[i] <> valor
senao
   escreval("Valor não encontrado.")
fimse
fimalgoritmo
