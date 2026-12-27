# Kaitō (快刀)

Fluxo leve de desenvolvimento com IA para projetos pessoais. Irmão do kiwami-ai-flow (projetos grandes), separado e sem mexer nele.

## O que tem aqui

- `skill/`: a skill `kaito` do Claude Code (SKILL.md, templates e script de varredura de segredo).
- `modelo/`: esqueleto de projeto com o checklist fixo, `.gitignore` e `.env.example`.

## Instalar

Copie a pasta `skill` para a pasta de skills do Claude Code, com o nome `kaito`:

```powershell
Copy-Item -Recurse -Force .\skill "$HOME\.claude\skills\kaito"
```

Precisa de Git para Windows (traz o `sh` usado pela varredura).

## Usar

Num projeto pessoal, abra o Claude Code e diga em uma frase o que quer, por exemplo:

> /kaito adicionar login com e-mail e senha

Para projeto novo, copie `modelo/` como base.

## Regras que valem em todo projeto

- Nenhum valor de credencial no repositório; `.gitignore` cobre `.env` e chaves.
- Varredura de segredo antes de cada commit.
- Entrada externa validada; erro sem dado sensível nem stack trace.
- Um teste de caminho feliz e um de erro por funcionalidade.
- Uma passada de revisão de segurança e bug óbvio só nas mudanças.
- Trabalho em branch, um commit por mudança. Tag só quando o dono decidir.

Fica de fora: especificação formal, cards, portões numerados, medição por step, protótipo de tela e documentação além de um README curto.

## Pronto

Roda, testes mínimos passam e a revisão não tem achado alto.
