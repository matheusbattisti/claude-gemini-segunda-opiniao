# Segunda opinião: o Claude escreve, o Gemini revisa

Uma skill que faz o Claude pedir ao Gemini uma revisão independente do que mudou no seu projeto, confere cada problema apontado e entrega uma tabela com a prova de cada um. Nada é corrigido sem você decidir.

Funciona nos dois sentidos: você pode pedir pelo Claude ou pelo Gemini. Quem recebe o pedido chama o outro.

Material do vídeo do canal Hora de Codar.

## Por que usar

Quem escreveu o código não enxerga os próprios erros. A IA escreve, testa e diz que está pronto, mas os testes também foram escritos por ela. Outro modelo, que não viu a conversa, olha com outros olhos. E como a leitura pesada fica com ele, a revisão gasta menos do limite do modelo que você usa para escrever.

## Como funciona

1. Você digita `/claude-gemini` (ou pede: "faça a segunda opinião sobre o que mudou neste projeto").
2. O modelo que recebeu o pedido chama o outro, que revisa sem ter visto a conversa e só com permissão de leitura.
3. Ele confere cada apontamento, rodando o código.
4. Você recebe uma tabela com o problema, se foi **confirmado** ou **descartado**, e a prova.
5. Ele pergunta o que corrigir. Não mexe em nada antes disso.

### Modo em dupla

Para comparar os dois, digite `/claude-gemini em dupla`.

Nesse modo os dois revisam em separado, sem um ver a lista do outro. A tabela ganha a coluna **quem achou** e termina com um placar. Acha um pouco mais e gasta mais.

## O que deu no meu teste

O mesmo código, uma funcionalidade de 700 linhas com 34 testes passando, revisado de três jeitos, uma vez cada:

| Jeito | Problemas confirmados | Tempo | Gasto do Claude |
|---|---|---|---|
| Claude revisando sozinho | 0 (olhou 11 suspeitas e descartou todas) | 4 min | referência |
| Segunda opinião (esta skill) | 4 | 3 min 20 s | 54% menor |
| Em dupla | 5 | 4 min | uns 25% menor |

É uma medição de cada, num projeto pequeno: serve de indício, não de prova. Em outra rodada o Claude sozinho achou 2 problemas.

## O que você precisa

- [Claude](https://claude.com/download), no aplicativo de computador (aba Code) ou no Claude Code pelo terminal
- [Antigravity CLI](https://antigravity.google/docs/install?tab=cli), o comando `agy`, instalado e logado com a sua conta Google. É por ele que o Gemini roda
- Git, com o projeto num repositório e o trabalho numa branch diferente da `main`

## Instalação

O jeito mais simples: abra o seu projeto no Claude e cole este pedido.

```
Instale no meu projeto a skill deste repositório: https://github.com/matheusbattisti/claude-gemini-segunda-opiniao
Copie a pasta claude-gemini para .claude/skills e também para .agents/skills. Não altere mais nada.
```

A pasta `.claude/skills` é onde o Claude procura skills. A pasta `.agents/skills` é onde o Antigravity CLI procura. Com a skill nas duas, você pode pedir por qualquer um.

Se preferir fazer à mão, no Windows (PowerShell), na raiz do seu projeto:

```powershell
git clone https://github.com/matheusbattisti/claude-gemini-segunda-opiniao $env:TEMP\claude-gemini
New-Item -ItemType Directory -Force .claude\skills, .agents\skills | Out-Null
Copy-Item -Recurse $env:TEMP\claude-gemini\claude-gemini .claude\skills\claude-gemini
Copy-Item -Recurse $env:TEMP\claude-gemini\claude-gemini .agents\skills\claude-gemini
```

No macOS e no Linux:

```bash
git clone https://github.com/matheusbattisti/claude-gemini-segunda-opiniao /tmp/claude-gemini
mkdir -p .claude/skills .agents/skills
cp -r /tmp/claude-gemini/claude-gemini .claude/skills/claude-gemini
cp -r /tmp/claude-gemini/claude-gemini .agents/skills/claude-gemini
```

## Uso

No Claude ou no `agy`, com o projeto aberto, numa conversa nova:

```
/claude-gemini
```

Se a skill não aparecer na lista ao digitar a barra, abra uma conversa nova: ela é carregada quando a conversa começa.

Para comparar os dois modelos:

```
/claude-gemini em dupla
```

Depois da tabela:

```
Corrija todos os confirmados, com um teste para cada um, e rode os testes.
```

## Ajustes

O script da skill aceita, além de quem é o outro revisor:

| O que | Padrão | Para que serve |
|---|---|---|
| base | `main` | com qual branch comparar |
| modelo do Gemini | `gemini-4-neon-medium` | modelo e esforço; rode `agy models` para ver a lista |

```powershell
.\.claude\skills\claude-gemini\scripts\pedir-revisao.ps1 -Outro gemini -Base develop -ModeloGemini gemini-4-neon-high
```

```bash
bash .claude/skills/claude-gemini/scripts/pedir-revisao.sh gemini develop gemini-4-neon-high
```

## O que saber antes

- **Leva alguns minutos.** A revisão do outro modelo leva de 3 a 5 minutos.
- **O resultado varia.** A mesma revisão, rodada duas vezes, não aponta exatamente as mesmas coisas.
- **O uso conta nos dois lados:** no seu plano do Claude (a parte menor) e na sua conta Google do `agy`.
- **O script cria um arquivo `segunda-opiniao.diff` na raiz do projeto** enquanto roda e apaga no fim.
- A versão do Windows foi testada no Windows 11 com PowerShell 5.1. A versão em bash foi testada no Git Bash do Windows; em macOS e Linux, abra uma issue se algo falhar.

## Licença

MIT
