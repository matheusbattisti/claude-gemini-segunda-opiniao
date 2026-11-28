---
name: claude-gemini
description: Faz o Claude e o Gemini trabalharem juntos no mesmo projeto. Três usos - mandar o Gemini construir algo enquanto você só comanda e confere ("construir"); pedir ao outro modelo uma revisão independente do que mudou, conferindo cada apontamento (o padrão, "segunda opinião"); ou os dois revisando em separado ("em dupla"). Use quando pedirem /claude-gemini, segunda opinião, revisão cruzada, revisão em dupla, ou para o Gemini construir, criar ou implementar alguma coisa.
---

# Claude + Gemini

Dois modelos no mesmo projeto, cada um fazendo o que rende mais. Quem escreve não é quem revisa, e a parte pesada fica com o outro modelo, o que poupa o seu limite.

Escolha o modo pelo pedido:

| O pedido | Modo |
|---|---|
| "construir", "criar", "implementar com o Gemini" | **Construir** |
| nada além do nome, "segunda opinião", "revisar" | **Segunda opinião** (o padrão) |
| "em dupla", "os dois", "compare" | **Revisão em dupla** |

A revisão funciona nos dois sentidos: se você é o Claude, o outro revisor é o Gemini; se você é o Gemini, o outro revisor é o Claude. O modo construir é só para quando você é o Claude.

## Construir

Você é o chefe: planeja, manda o Gemini construir e confere. Não escreva o código você mesmo.

1. **Prepare a pasta.** Se ela ainda não tem Git, rode `git init`.
2. **Escreva o pedido** num arquivo `claude-gemini-pedido.md`, na raiz do projeto. Seja específico, porque o Gemini não viu a conversa: o que construir, as regras, a tecnologia, como rodar e como testar. Peça testes automatizados.
3. **Mande construir.** Rode `scripts/construir.ps1` no Windows, ou `bash scripts/construir.sh` no macOS e no Linux. Leva de 5 a 10 minutos: use um tempo limite de 10 minutos, ou rode em segundo plano, e espere terminar. Enquanto espera, não escreva código.
4. **Confira o que voltou.** Rode os testes e suba o projeto. Se faltar algo pequeno, ajuste você mesmo. Se faltar muito, reescreva o pedido e mande de novo.
5. **Salve um ponto.** Apague o `claude-gemini-pedido.md` e faça um commit com uma mensagem clara. É a partir desse ponto que a revisão vai enxergar o que mudou depois.
6. **Conte o que foi feito**, em linguagem simples, e como abrir o projeto.

## Segunda opinião (padrão)

Só o outro modelo revisa. É o modo rápido e que gasta menos do seu limite.

1. **Peça a revisão do outro modelo.** Rode o script dizendo quem é o OUTRO revisor:
   - Você é o Claude: `scripts/pedir-revisao.ps1 -Outro gemini` no Windows, ou `bash scripts/pedir-revisao.sh gemini` no macOS e no Linux.
   - Você é o Gemini: `scripts/pedir-revisao.ps1 -Outro claude` no Windows, ou `bash scripts/pedir-revisao.sh claude` no macOS e no Linux.
   O script descobre sozinho o que mudou: em relação à branch `main`, se você está em outra branch, ou desde o último commit, se está na `main`. O outro modelo roda só para ler e não altera nada. Leva de 3 a 5 minutos: use um tempo limite de 10 minutos e espere terminar. Enquanto espera, NÃO faça a sua própria revisão nem leia o projeto inteiro: a ideia deste modo é poupar o seu limite.
2. **Confira cada apontamento que voltar.** Para cada um, escreva um teste rápido ou rode o código com o exemplo. Apague os arquivos de teste que você criar.
3. **Mostre uma tabela** com estas colunas: o problema, em linguagem simples; se foi **confirmado** ou **descartado**; e a prova (o que você rodou e o que saiu).
4. **Não corrija nada ainda.** Pergunte quais dos confirmados devem ser corrigidos.

## Revisão em dupla

Faça os passos da segunda opinião, com estas diferenças:

- Depois de disparar o script, faça a SUA revisão, sem olhar a do outro: leia o que mudou e anote os problemas reais, com arquivo, linha e exemplo. Feche a sua lista ANTES de ler a resposta do outro modelo, e não mude a lista depois. Se você consegue rodar comandos em segundo plano, rode o script assim e revise enquanto espera.
- Confira os apontamentos das duas listas.
- A tabela ganha a coluna **quem achou**: Claude, Gemini ou os dois. O mesmo problema apontado pelos dois entra uma vez só.
- Feche com o placar, numa linha: quantos o Claude achou, quantos o Gemini achou, quantos em comum e quantos confirmados no total.

## Regras

- Apontamento sem prova não entra como confirmado.
- Estilo, nome de variável e preferência não são problema: descarte.
- Explique cada problema de um jeito que alguém que não programa entenda o que dá errado para o usuário do sistema.
- Se um script falhar (o outro modelo não está instalado ou não está logado, ou não há nada novo para revisar), diga isso com clareza e pare. Não finja o trabalho do outro.
