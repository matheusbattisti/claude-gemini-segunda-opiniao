# Segunda opinião: Claude e Gemini revisando juntos

Uma skill que faz o Claude e o Gemini revisarem o seu projeto em separado, confere cada problema apontado e entrega uma tabela só, com a prova de cada um. Nada é corrigido sem você decidir.

Funciona nos dois sentidos: você pode pedir pelo Claude ou pelo Gemini. Quem recebe o pedido chama o outro.

Material do vídeo do canal Hora de Codar.

## Por que usar

Quem escreveu o código não enxerga os próprios erros. A IA escreve, testa e diz que está pronto, mas os testes também foram escritos por ela. E cada modelo enxerga coisas diferentes: no meu teste, cada um achou problemas que o outro não viu.

## Como funciona

1. Você pede: `Faça a segunda opinião sobre o que mudou neste projeto.`
2. O modelo que recebeu o pedido chama o outro, que revisa sem ter visto a conversa e só com permissão de leitura.
3. Enquanto isso, ele faz a própria revisão, sem olhar a do outro.
4. Ele confere cada apontamento das duas listas, rodando o código.
5. Você recebe uma tabela com o problema, quem achou, se foi **confirmado** ou **descartado**, e a prova. No fim vem o placar.
6. Ele pergunta o que corrigir. Não mexe em nada antes disso.

## O que você precisa

- [Claude](https://claude.com/download), no aplicativo de computador (aba Code) ou no Claude Code pelo terminal
- [Antigravity CLI](https://antigravity.google/docs/install?tab=cli), o comando `agy`, instalado e logado com a sua conta Google. É por ele que o Gemini roda
- Git, com o projeto num repositório e o trabalho numa branch diferente da `main`

## Instalação

O jeito mais simples: abra o seu projeto no Claude e cole este pedido.

```
Instale no meu projeto a skill deste repositório: https://github.com/matheusbattisti/claude-gemini-segunda-opiniao
Copie a pasta segunda-opiniao para .claude/skills e também para .agents/skills. Não altere mais nada.
```

A pasta `.claude/skills` é onde o Claude procura skills. A pasta `.agents/skills` é onde o Antigravity CLI procura. Com a skill nas duas, você pode pedir por qualquer um.

Se preferir fazer à mão, no Windows (PowerShell), na raiz do seu projeto:

```powershell
git clone https://github.com/matheusbattisti/claude-gemini-segunda-opiniao $env:TEMP\segunda-opiniao
New-Item -ItemType Directory -Force .claude\skills, .agents\skills | Out-Null
Copy-Item -Recurse $env:TEMP\segunda-opiniao\segunda-opiniao .claude\skills\segunda-opiniao
Copy-Item -Recurse $env:TEMP\segunda-opiniao\segunda-opiniao .agents\skills\segunda-opiniao
```

No macOS e no Linux:

```bash
git clone https://github.com/matheusbattisti/claude-gemini-segunda-opiniao /tmp/segunda-opiniao
mkdir -p .claude/skills .agents/skills
cp -r /tmp/segunda-opiniao/segunda-opiniao .claude/skills/segunda-opiniao
cp -r /tmp/segunda-opiniao/segunda-opiniao .agents/skills/segunda-opiniao
```

## Uso

No Claude ou no `agy`, com o projeto aberto:

```
Faça a segunda opinião sobre o que mudou neste projeto.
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
.\.claude\skills\segunda-opiniao\scripts\pedir-revisao.ps1 -Outro gemini -Base develop -ModeloGemini gemini-4-neon-high
```

```bash
bash .claude/skills/segunda-opiniao/scripts/pedir-revisao.sh gemini develop gemini-4-neon-high
```

## O que saber antes

- **É lento.** A revisão do outro modelo leva de 3 a 5 minutos. O fluxo inteiro, com a conferência, passa disso.
- **O resultado varia.** A mesma revisão, rodada duas vezes, não aponta exatamente as mesmas coisas.
- **O uso conta nos dois lados:** no seu plano do Claude e na sua conta Google do `agy`.
- **O script cria um arquivo `segunda-opiniao.diff` na raiz do projeto** enquanto roda e apaga no fim.
- A versão do Windows foi testada no Windows 11 com PowerShell 5.1. A versão em bash foi testada no Git Bash do Windows; em macOS e Linux, abra uma issue se algo falhar.

## Licença

MIT
