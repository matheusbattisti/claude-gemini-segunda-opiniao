---
name: segunda-opiniao
description: Faz duas revisões independentes do que mudou no projeto, a sua e a de outro modelo (o Gemini, se você é o Claude; o Claude, se você é o Gemini), confere cada apontamento e mostra tudo numa tabela só. Use quando terminar uma funcionalidade, antes de dar o trabalho por pronto, ou quando pedirem segunda opinião, revisão em dupla ou revisão cruzada.
---

# Segunda opinião

Quem escreveu o código não enxerga os próprios erros, e cada modelo enxerga coisas diferentes. Esta skill junta duas revisões feitas em separado: a sua e a de outro modelo, que não viu nada da conversa.

Funciona nos dois sentidos. Se você é o Claude, o outro revisor é o Gemini. Se você é o Gemini, o outro revisor é o Claude.

## Passos

1. **Peça a revisão do outro modelo.** Rode o script desta skill dizendo quem é o OUTRO revisor:
   - Você é o Claude: `scripts/pedir-revisao.ps1 -Outro gemini` no Windows, ou `bash scripts/pedir-revisao.sh gemini` no macOS e no Linux.
   - Você é o Gemini: `scripts/pedir-revisao.ps1 -Outro claude` no Windows, ou `bash scripts/pedir-revisao.sh claude` no macOS e no Linux.
   O script manda para o outro modelo o que mudou em relação à branch `main`. Ele roda só para ler e não altera nada. Leva de 3 a 5 minutos: use um tempo limite de 10 minutos e espere terminar. Se você consegue rodar comandos em segundo plano, rode assim e siga para o passo 2 enquanto espera.
2. **Faça a SUA revisão, sem olhar a do outro.** Leia o que mudou em relação à `main` e anote os problemas reais que você encontrar, com arquivo, linha e um exemplo concreto. Feche a sua lista ANTES de ler a resposta do outro modelo, e não mude a lista depois.
3. **Confira cada apontamento das duas listas.** Para cada um, escreva um teste rápido ou rode o código com o exemplo. Apague os arquivos de teste que você criar.
4. **Mostre uma tabela só**, com estas colunas: o problema, em linguagem simples; quem achou (Claude, Gemini ou os dois); se foi **confirmado** ou **descartado**; e a prova (o que você rodou e o que saiu).
5. **Feche com o placar**, numa linha: quantos o Claude achou, quantos o Gemini achou, quantos os dois acharam em comum e quantos foram confirmados no total.
6. **Não corrija nada ainda.** Pergunte quais dos confirmados devem ser corrigidos.

## Regras

- Apontamento sem prova não entra como confirmado.
- Estilo, nome de variável e preferência não são problema: descarte.
- O mesmo problema apontado pelos dois entra uma vez só, marcado como "os dois".
- Explique cada problema de um jeito que alguém que não programa entenda o que dá errado para o usuário do sistema.
- Se o script falhar (o outro modelo não está instalado ou não está logado), diga isso com clareza, mostre só a sua revisão e avise que faltou a segunda opinião. Não finja a revisão do outro.
