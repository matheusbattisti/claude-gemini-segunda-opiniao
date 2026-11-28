# Claude + Gemini: os dois trabalhando no mesmo projeto

Uma skill que põe o Claude e o Gemini para trabalhar juntos. O Claude comanda, o Gemini constrói, e um revisa o que o outro escreveu. Tudo por pedidos simples, sem editor de código.

Material do vídeo do canal Hora de Codar.

## O que ela faz

| Você digita | O que acontece |
|---|---|
| `/claude-gemini construir ...` | O Claude escreve o pedido detalhado, manda o Gemini construir, confere o resultado e salva um ponto no Git |
| `/claude-gemini` | O Gemini revisa o que mudou no projeto, sem ter visto a conversa. O Claude confere cada problema apontado e mostra uma tabela com a prova |
| `/claude-gemini em dupla` | Os dois revisam em separado e a tabela mostra quem achou o quê, com placar |

Nada é corrigido sem você decidir.

## Por que usar

- **Quem escreve não enxerga os próprios erros.** A IA escreve, testa e diz que está pronto, mas os testes também foram escritos por ela. Outro modelo, que não viu a conversa, olha com outros olhos.
- **Poupa o seu limite do Claude.** A parte pesada, escrever muito código ou ler o projeto inteiro, fica com o Gemini, na sua conta Google.

## O que você precisa

- [Claude](https://claude.com/download), no aplicativo de computador (aba Code) ou no Claude Code pelo terminal
- [Antigravity CLI](https://antigravity.google/docs/install?tab=cli), o comando `agy`, instalado e logado com a sua conta Google. É por ele que o Gemini roda
- Git instalado

## Instalação

Abra a pasta do seu projeto no Claude (pode ser uma pasta vazia) e cole este pedido:

```
Instale no meu projeto a skill deste repositório: https://github.com/matheusbattisti/claude-gemini-segunda-opiniao
Copie a pasta claude-gemini para .claude/skills e também para .agents/skills. Não altere mais nada.
```

Depois abra uma conversa nova: a skill é carregada quando a conversa começa.

A pasta `.claude/skills` é onde o Claude procura skills. A pasta `.agents/skills` é onde o Antigravity CLI procura.

Se preferir fazer à mão, no Windows (PowerShell), na pasta do seu projeto:

```powershell
git clone https://github.com/matheusbattisti/claude-gemini-segunda-opiniao $env:TEMP\claude-gemini-skill
New-Item -ItemType Directory -Force .claude\skills, .agents\skills | Out-Null
Copy-Item -Recurse $env:TEMP\claude-gemini-skill\claude-gemini .claude\skills\claude-gemini
Copy-Item -Recurse $env:TEMP\claude-gemini-skill\claude-gemini .agents\skills\claude-gemini
```

No macOS e no Linux:

```bash
git clone https://github.com/matheusbattisti/claude-gemini-segunda-opiniao /tmp/claude-gemini-skill
mkdir -p .claude/skills .agents/skills
cp -r /tmp/claude-gemini-skill/claude-gemini .claude/skills/claude-gemini
cp -r /tmp/claude-gemini-skill/claude-gemini .agents/skills/claude-gemini
```

## Uso

### 1. Mandar o Gemini construir

```
/claude-gemini construir um sistema de reserva de quadras esportivas: três quadras, horários das 8h às 22h, reserva com o nome do cliente, uma página web simples e testes
```

O Claude vira o chefe: detalha o pedido, chama o Gemini, espera, roda os testes e salva um ponto no Git. Leva de 5 a 10 minutos.

### 2. Pedir a segunda opinião

Depois de qualquer mudança no projeto, feita pelo Claude ou por você:

```
/claude-gemini
```

A revisão olha o que mudou desde o último ponto salvo (commit), ou em relação à branch `main` se você trabalha em outra branch. Leva de 3 a 5 minutos.

### 3. Comparar os dois

```
/claude-gemini em dupla
```

### 4. Corrigir

```
Corrija todos os confirmados, com um teste para cada um, e rode os testes.
```

A revisão também funciona no sentido contrário: pedindo pelo `agy`, é o Gemini que chama o Claude para revisar.

## O que deu no meu teste

Uma pasta vazia, três pedidos em sequência, uma vez cada (28/11/2026):

| Etapa | Quem escreveu | Resultado | Tempo |
|---|---|---|---|
| Construir o sistema | Gemini, a mando do Claude | pronto, 11 testes passando | 8 min |
| Ampliar com cinco regras novas | Claude | 27 testes passando | 7 min |
| Segunda opinião | Gemini revisa, Claude confere | 4 problemas reais, os 4 confirmados | 4 min |

Em outro teste, com o mesmo código revisado de três jeitos:

| Jeito | Problemas confirmados | Gasto do Claude |
|---|---|---|
| Claude revisando sozinho | 0 (olhou 11 suspeitas e descartou todas) | referência |
| Segunda opinião | 4 | 54% menor |
| Em dupla | 5 | uns 25% menor |

É uma medição de cada, num projeto pequeno: serve de indício, não de prova. O resultado muda a cada vez que roda.

## O que saber antes

- **Leva alguns minutos.** O outro modelo trabalha de 3 a 10 minutos por pedido.
- **O uso conta nos dois lados:** no seu plano do Claude (a parte menor) e na sua conta Google do `agy`.
- **No modo construir, o Gemini cria e altera arquivos da pasta do projeto.** Na revisão, ele roda só para ler.
- **O script da revisão cria um arquivo `segunda-opiniao.diff` na raiz do projeto** enquanto roda e apaga no fim.
- A versão do Windows foi testada no Windows 11 com PowerShell 5.1. A versão em bash da revisão foi testada no Git Bash do Windows; a de construir e o uso em macOS e Linux não foram testados. Abra uma issue se algo falhar.

## Licença

MIT
