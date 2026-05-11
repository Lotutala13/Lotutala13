algoritmo "MergeSort"

var
   v: vetor[1..10] de inteiro
   i: inteiro

// Procedimento Merge
Procedimento merge(var v: vetor[1..10] de inteiro, inicio, meio, fim: inteiro)

Var
   Aux: v[1..10] de inteiro
   I, j, k: inteiro

Inicio

   I <- inicio
   J <- meio + 1
   K <- inicio

   // Junta os dois lados ordenados
   Enquanto i <= meio e j <= fim faca

      Se v[i] < v[j] entao
         Aux[k] <- v[i]
         I <- i + 1
      Senao
         Aux[k] <- v[j]
         J <- j + 1
      Fimse

      K <- k + 1

   Fimenquanto

   // Copia restantes da esquerda
   Enquanto i <= meio faca
      Aux[k] <- v[i]
      I <- i + 1
      K <- k + 1
   Fimenquanto

   // Copia restantes da direita
   Enquanto j <= fim faca
      Aux[k] <- v[j]
      J <- j + 1
      K <- k + 1
   Fimenquanto
   // Copia de volta ao vetor original
   Para i de inicio ate fim faca
      V[i] <- aux[i]
   Fimpara
Fimprocedimento
// Procedimento Merge Sort
Procedimento mergeSort(var v: vetor[1..10] de inteiro, inicio, fim: inteiro)
Var
   Meio: inteiro
Inicio
   Se inicio < fim entao
      Meio <- (inicio + fim) div 2
      mergeSort(v, inicio, meio)
      mergeSort(v, meio + 1, fim)
      merge(v, inicio, meio, fim)
   fimse
fimprocedimento
inicio
// Entrada dos dados
Para i de 1 ate 10 faca
   Escreva("Digite o valor ", i, ": ")
   Leia(v[i])
Fimpara
// Ordenação
mergeSort(vetor, 1, 10)
// Saída
Escreval("Vetor ordenado:")
Para i de 1 ate 10 faca
   Escreval(vetor[i])
Fimpara
Fimalgoritmo

