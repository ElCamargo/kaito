# Kaitō (快刀)

**Um fluxo leve de desenvolvimento com IA para projetos pessoais: pouca cerimônia, nada inseguro, nada ruim no final.**

Kaitō (快刀, "a faca afiada") é uma skill do [Claude Code](https://claude.com/claude-code). Serve para projetos pequenos e pessoais, onde o kiwami-ai-flow seria pesado demais. É separado do [kiwami-ai-flow](https://github.com/ElCamargo/kiwami-ai-flow) e não altera nada dele.

## Como funciona

Você diz em uma frase o que quer. O Kaitō faz o resto, na mesma ordem sempre:

```
escopo em uma frase → branch feat/<slug> → implementação mínima
  → testes (feliz + erro) → varredura de segredo → revisão → commit → pronto
  → (depois do merge) limpeza
```

- **Escopo**: uma frase sua. Se faltar algo que muda o resultado, ele pergunta uma vez.
- **Branch**: nunca commita direto no `main`.
- **Implementação**: a menor mudança que resolve. Reusa o que já existe no código.
- **Testes**: um de caminho feliz e um de erro por funcionalidade.
- **Varredura**: procura credencial no que está staged. Se achar, para antes do commit.
- **Revisão**: uma passada só nas linhas alteradas, procurando falha de segurança e bug óbvio.
- **Commit**: um por mudança.
- **Limpeza**: depois do merge, ou com `/kaito limpar`, tira a branch local, as worktrees de subagente e os processos que a sessão subiu. Só sai o que está mesclado em `origin/main`; branch remota só com você confirmando.

**Pronto** = roda, testes mínimos passam e a revisão não tem achado alto.

**Tag, push, criação de repositório no GitHub e merge: só com você decidindo.**

## Regras que valem em todo projeto

- Nenhum valor de credencial no repositório; credencial vem de variável de ambiente ou `.env` local.
- `.gitignore` cobre `.env`, `.env.*` (menos `.env.example`), chaves e certificados.
- Entrada externa validada na borda.
- Erro sem dado sensível e sem stack trace.
- Trabalho em branch, um commit por mudança.

## O que tem aqui

- `skill/`: a skill `kaito` (SKILL.md, templates e `scripts/varredura-segredos.sh`).
- `modelo/`: esqueleto de projeto com checklist fixo, `.gitignore` e `.env.example`.

## Fica de fora

Especificação formal, cards, portões numerados, medição por step, protótipo de tela e documentação além de um README curto. Se o projeto crescer a ponto de precisar disso, migre para o kiwami-ai-flow.

## Instalar

Copie o conteúdo de `skill` para a pasta `kaito` das skills do Claude Code. O mesmo comando instala e atualiza.

Primeiro, baixe o repositório e entre nele:

```
git clone https://github.com/ElCamargo/kaito.git
cd kaito
```

No Mac ou Linux:

```bash
mkdir -p ~/.claude/skills/kaito && cp -R skill/. ~/.claude/skills/kaito/
```

No Windows (PowerShell):

```powershell
New-Item -ItemType Directory -Force "$HOME\.claude\skills\kaito" | Out-Null; Copy-Item -Recurse -Force .\skill\* "$HOME\.claude\skills\kaito"
```

Para atualizar depois, rode `git pull` e repita o comando. No Windows, precisa do Git para Windows (traz o `sh` usado pela varredura). Feche e abra o Claude Code depois de copiar.

## Usar

Num projeto pessoal, abra o Claude Code e diga o escopo em uma frase:

> /kaito adicionar login com e-mail e senha

Para projeto novo, copie `modelo/` como base (`CHECKLIST.md`, `.gitignore`, `.env.example`, `README.md`).

Para checar um commit antes de fazê-lo, rode na raiz do repositório (no Windows, pelo Git Bash):

```
sh ~/.claude/skills/kaito/scripts/varredura-segredos.sh
```

## Pronto

Roda, testes mínimos passam e a revisão não tem achado alto.

## Licença

[MIT](LICENSE).
