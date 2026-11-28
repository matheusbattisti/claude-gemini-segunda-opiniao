---
name: claude-gemini
description: Pede a outro modelo (o Gemini, se você é o Claude; o Claude, se você é o Gemini) uma revisão independente do que mudou no projeto, confere cada apontamento e mostra numa tabela. Use quando terminar uma funcionalidade, antes de dar o trabalho por pronto, ou quando pedirem segunda opinião, revisão cruzada, revisão em dupla ou /claude-gemini.
---

# Claude + Gemini: segunda opinião

Quem escreveu o código não enxerga os próprios erros. Esta skill chama outro modelo, que não viu nada da conversa, para revisar o que mudou. Você só confere o que ele apontar.

Funciona nos dois sentidos. Se você é o Claude, o outro revisor é o Gemini. Se você é o Gemini, o outro revisor é o Claude.

Tem dois modos:

- **Segunda opinião (o padrão):** só o outro modelo revisa. É o modo rápido e que gasta menos do seu limite, porque a leitura pesada fica com o outro.
- **Revisão em dupla:** só quando pedirem "em dupla", "os dois" ou "compare". Você também revisa, em separado, e a tabela mostra quem achou o quê.

## Segunda opinião (padrão)

1. **Peça a revisão do outro modelo.** Rode o script desta skill dizendo quem é o OUTRO revisor:
   - Você é o Claude: `scripts/pedir-revisao.ps1 -Outro gemini` no Windows, ou `bash scripts/pedir-revisao.sh gemini` no macOS e no Linux.
   - Você é o Gemini: `scripts/pedir-revisao.ps1 -Outro claude` no Windows, ou `bash scripts/pedir-revisao.sh claude` no macOS e no Linux.
   O script manda para o outro modelo o que mudou em relação à branch `main`. Ele roda só para ler e não altera nada. Leva de 3 a 5 minutos: use um tempo limite de 10 minutos e espere terminar. Enquanto espera, NÃO faça a sua própria revisão nem leia o projeto inteiro: a ideia deste modo é poupar o seu limite.
2. **Confira cada apontamento que voltar.** Para cada um, escreva um teste rápido ou rode o código com o exemplo. Apague os arquivos de teste que você criar.
3. **Mostre uma tabela** com estas colunas: o problema, em linguagem simples; se foi **confirmado** ou **descartado**; e a prova (o que você rodou e o que saiu).
4. **Não corrija nada ainda.** Pergunte quais dos confirmados devem ser corrigidos.

## Revisão em dupla (só quando pedirem)

Faça os passos acima, com estas diferenças:

- Depois de disparar o script, faça a SUA revisão, sem olhar a do outro: leia o que mudou em relação à `main` e anote os problemas reais, com arquivo, linha e exemplo. Feche a sua lista ANTES de ler a resposta do outro modelo, e não mude a lista depois. Se você consegue rodar comandos em segundo plano, rode o script assim e revise enquanto espera.
- Confira os apontamentos das duas listas.
- A tabela ganha a coluna **quem achou**: Claude, Gemini ou os dois. O mesmo problema apontado pelos dois entra uma vez só.
- Feche com o placar, numa linha: quantos o Claude achou, quantos o Gemini achou, quantos em comum e quantos confirmados no total.

## Regras

- Apontamento sem prova não entra como confirmado.
- Estilo, nome de variável e preferência não são problema: descarte.
- Explique cada problema de um jeito que alguém que não programa entenda o que dá errado para o usuário do sistema.
- Se o script falhar (o outro modelo não está instalado ou não está logado), diga isso com clareza e pare. Não finja a revisão do outro.
