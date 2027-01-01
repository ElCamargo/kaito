# Checklist Kaitō

**Escopo (uma frase):** 

**Branch:** `feat/`

## Antes de começar

- [ ] Escopo escrito em uma frase, acima
- [ ] Branch criada a partir de `main` atualizado

## Por funcionalidade

- [ ] Entrada externa validada na borda
- [ ] Erro devolve mensagem genérica, sem dado sensível nem stack trace
- [ ] Nenhum valor de credencial no código (vem de variável de ambiente)
- [ ] Teste de caminho feliz
- [ ] Teste de erro

## Antes de cada commit

- [ ] Varredura de segredo limpa (`sh <skill>/scripts/varredura-segredos.sh`)
- [ ] Um commit por mudança, com mensagem curta

## Antes de fechar

- [ ] Roda localmente
- [ ] Testes mínimos passam
- [ ] Revisão de segurança e bug óbvio só nas mudanças: sem achado alto
- [ ] README curto diz como rodar
- [ ] Tag só se o dono decidir (não criada por padrão)

## Depois do merge

- [ ] Limpeza feita: saiu só o que está mesclado em `origin/main`
