#!/usr/bin/env bash
# Pede a outro modelo uma revisao do que mudou no projeto e mostra a resposta.
#   bash pedir-revisao.sh gemini : chama o Gemini pelo Antigravity CLI (agy). Use quando quem pede e o Claude.
#   bash pedir-revisao.sh claude : chama o Claude pelo Claude Code (claude). Use quando quem pede e o Gemini.
# Opcionais: com o que comparar (padrao: a main, ou o ultimo commit) e o modelo do Gemini.
# O outro modelo roda so para ler: ele nao altera nenhum arquivo.
OUTRO="$1"
BASE="$2"
MODELO_GEMINI="${3:-gemini-4-neon-medium}"
NOME="segunda-opiniao.diff"

case "$OUTRO" in
  gemini) COMANDO="agy"; NOME_DO_OUTRO="o Antigravity CLI (agy)" ;;
  claude) COMANDO="claude"; NOME_DO_OUTRO="o Claude Code (claude)" ;;
  *) echo "ERRO: diga quem e o outro revisor: gemini ou claude."; exit 1 ;;
esac
if ! command -v "$COMANDO" >/dev/null 2>&1; then echo "ERRO: $NOME_DO_OUTRO nao esta instalado."; exit 1; fi
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then echo 'ERRO: esta pasta nao tem Git. Rode "git init", faca um commit do que ja existe e tente de novo depois da proxima mudanca.'; exit 1; fi

# Com o que comparar: a branch main, se voce esta em outra branch; senao, o ultimo commit.
if [ -z "$BASE" ]; then
  if git rev-parse --verify --quiet main >/dev/null 2>&1 && [ "$(git branch --show-current)" != "main" ]; then BASE="main"; else BASE="HEAD"; fi
fi
# Entra o que ja foi commitado na branch e o que ainda esta so nos arquivos.
# Os arquivos novos entram no diff so durante a comparacao, e as pastas de skills ficam de fora.
LISTA="$(mktemp)"
trap 'rm -f "$NOME" "$LISTA"' EXIT
git ls-files --others --exclude-standard -z -- . ':(exclude).claude' ':(exclude).agents' > "$LISTA"
if [ -s "$LISTA" ]; then xargs -0 git add -N -- < "$LISTA" 2>/dev/null; fi
# O diff vai num arquivo temporario dentro do projeto, apagado no fim.
git diff "$BASE" -- . ':(exclude).claude' ':(exclude).agents' > "$NOME"
if [ -s "$LISTA" ]; then xargs -0 git reset -q -- < "$LISTA" 2>/dev/null; fi
if [ ! -s "$NOME" ]; then echo "ERRO: nao ha nada novo para revisar (comparei com $BASE). A revisao olha o que mudou desde a main ou desde o ultimo commit."; exit 1; fi

PEDIDO="Revise as mudancas que estao no arquivo $NOME, na raiz deste projeto. As regras do negocio estao no README. Aponte so problemas reais, que mudam o comportamento do sistema: para cada um, diga o arquivo, a linha e um exemplo concreto que mostra o erro. Nao corrija nada, nao altere nenhum arquivo e nao comente estilo. Responda em portugues do Brasil. Voce pode ler os outros arquivos do projeto."
if [ "$OUTRO" = "gemini" ]; then
  SAIDA="$(agy --sandbox --model "$MODELO_GEMINI" -p "$PEDIDO" 2>/dev/null)"
else
  SAIDA="$(claude -p "$PEDIDO" --allowedTools "Read,Grep,Glob" < /dev/null 2>/dev/null)"
fi
if [ -z "$SAIDA" ]; then echo "ERRO: $NOME_DO_OUTRO nao respondeu. Abra ele uma vez no terminal para conferir o login."; exit 1; fi
echo "$SAIDA"
