---
name: kaito
description: Fluxo leve de desenvolvimento com IA para projetos pessoais (Kaitō). Use quando o dono disser /kaito, pedir para começar, continuar ou entregar uma mudança num projeto pessoal, ou pedir o checklist do Kaitō. Não use em projetos grandes que seguem o kiwami-ai-flow.
---

# Kaitō (快刀)

Fluxo leve para projetos pessoais: pouca cerimônia, nada inseguro, nada ruim no final.
Responda em português. Sem documentação extra, sem cards, sem portões.

## Entrada

O dono define o escopo em uma frase. Se faltar algo que muda o resultado, pergunte uma vez.
Se não, assuma o caminho mais simples e diga qual foi.

## Regras fixas (todo projeto, sem exceção)

1. Nenhum valor de credencial no repositório. Credencial vem de variável de ambiente ou de `.env` local.
2. `.gitignore` cobre `.env`, `.env.*` (menos `.env.example`), chaves e certificados. Modelo em `templates/gitignore`.
3. Varredura de segredo antes de cada commit: `sh <pasta-da-skill>/scripts/varredura-segredos.sh`. Se achar algo, pare e corrija. Não commite.
4. Entrada externa (usuário, HTTP, arquivo, variável de ambiente lida como dado) é validada na borda, antes de usar.
5. Erro não vaza dado nem stack trace. Para o usuário: mensagem genérica. Detalhe vai para log local sem dado sensível.
6. Cada funcionalidade nova tem um teste de caminho feliz e um teste de erro.
7. Uma passada de revisão só nas linhas alteradas (`git diff main...`): segurança e bug óbvio. Sem relatório, sem portão.
8. Trabalho em branch `feat/<slug>` a partir de `main`. Nunca commitar direto em `main`.
9. Um commit por mudança, mensagem curta.
10. Tag só quando o dono decidir. Push, criação de repositório no GitHub e instalação da skill em `~/.claude` só com confirmação do dono.

## Fluxo

1. **Escopo**: uma frase do dono, anotada no topo de `CHECKLIST.md` do projeto (copie de `templates/CHECKLIST.md` se não existir).
2. **Branch**: `git switch -c feat/<slug>` a partir de `main` atualizado.
3. **Implementação**: a menor mudança que resolve. Reuse o que já existe no código antes de escrever. Sem abstração que não foi pedida.
4. **Testes**: um feliz e um de erro por funcionalidade. Rode e veja passar.
5. **Varredura**: rode o script de segredo. Staged limpo é pré-condição do commit.
6. **Revisão**: uma passada em `git diff main...` procurando falha de segurança e bug óbvio. Achado alto: corrige antes de fechar. Achado baixo: anota ou ignora, diga o que ignorou.
7. **Commit**: um por mudança. Mensagem em português, dizendo o que muda e por quê.
8. **Pronto** = roda, testes mínimos passam, revisão sem achado alto. Diga isso em uma linha.
9. **Limpeza**: só depois do merge em `main`, ou quando o dono pedir `/kaito limpar`. Siga a seção abaixo.

## Limpeza

Só sai o que o `origin/main` prova mesclado. Na dúvida, fica, e você diz por quê.

1. **Atualizar**: com a árvore limpa, `git fetch --prune`, `git switch main` e `git merge --ff-only origin/main`. Se algum falhar, pare e avise.
2. **Worktrees de subagente** (só as de `.claude/worktrees/agent-*` em `git worktree list`): remova com `git worktree remove <pasta>` se a ponta passar na prova do item 3 e `git -C <pasta> status --porcelain --ignored` não mostrar nada além do que se regenera (`node_modules`, `dist`, cache). `.env` ali segura a worktree. Apague a branch dela pelo item 3.
3. **Branch local** da atividade: `git merge-base --is-ancestor <branch> origin/main && git branch -d <branch>`. Não troque a prova pelo `-d` sozinho: ele aceita branch que só foi enviada ao origin, sem merge. Merge por squash não passa na prova: a branch fica, avise.
4. **Processos e contêineres**: pare só os que esta sessão subiu, por PID ou id exato. Nunca por nome ou padrão. Volume nunca sai.
5. **Branch remota**: se ainda existir e estiver mesclada, liste. `git push origin --delete <branch>` só com confirmação do dono.

Feche com uma linha: o que saiu, o que ficou e por quê. Nunca use `git branch -D`, `git worktree remove --force` nem `rm -rf` na limpeza.

Nunca: tag, push, `git push --force`, criar repositório remoto, editar `kiwami-ai-flow` ou projetos fora da pasta em uso.

## Fica de fora

Especificação formal, cards, portões numerados, medição por step, protótipo de tela, documentação além de um README curto. Se o projeto crescer a ponto de pedir isso, sugira migrar para o kiwami-ai-flow em vez de inflar o Kaitō.

## Arquivos de apoio

- `templates/CHECKLIST.md`: checklist fixo do projeto (copiar para a raiz do projeto).
- `templates/gitignore`: `.gitignore` base (copiar como `.gitignore`).
- `templates/README.md`: README curto (copiar e preencher).
- `scripts/varredura-segredos.sh`: varredura do que está staged. Rodar na raiz do repositório com `sh`. Não imprime o valor encontrado, só o arquivo.
