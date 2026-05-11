algoritmo "Ordenar_Matriz_Por_Linhas"
var
   m: vetor[1..5,1..5] de inteiro
   i, j, k, aux: inteiro
inicio
// Entrada dos valores
escreval("Digite os valores da matriz:")
para i de 1 ate 5 faca
   para j de 1 ate 5 faca
      escreva("Matriz[", i, ",", j, "]: ")
      leia(m[i,j])
   fimpara
fimpara
// Ordenação de cada linha
para i de 1 ate 5 faca
   para j de 1 ate 4 faca
      para k de j + 1 ate 5 faca
         se m[i,j] > m[i,k] entao
            aux <- m[i,j]
            m[i,j] <- m[i,k]
            m[i,k] <- aux
         fimse
      fimpara
   fimpara
fimpara
// Exibição da matriz ordenada
escreval("Matriz ordenada por linhas:")
para i de 1 ate 5 faca
   para j de 1 ate 5 faca
      escreva(m[i,j], " ")
   fimpara
   escreval()
fimpara
fimalgoritmo

