algoritmo "Insertion_Sort_Deslocamentos"
var
v: vetor[1..10] de inteiro
i, j, chave: inteiro
deslocamentos: inteiro
inicio
deslocamentos <- 0
para i de 1 ate 10 faca
   escreva("Digite o valor ", i, ": ")
   leia(v[i])
fimpara
// Insertion Sort
para i de 2 ate 10 faca
   chave <- v[i]
   j <- i - 1
   enquanto (j >= 1) e (v[j] > chave) faca
      v[j + 1] <- v[j]
      j <- j - 1
      deslocamentos <- deslocamentos + 1
   fimenquanto
   v[j + 1] <- chave
fimpara

escreval("====Ordenando os vectores====")
para i de 1 ate 10 faca
   escreva(v[i],"..")
fimpara
escreval("Número de deslocamentos: ", deslocamentos)
fimalgoritmo
