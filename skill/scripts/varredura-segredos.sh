#!/bin/sh
# Varredura de segredo no que está staged (Kaitō).
# Uso, na raiz do repositório:  sh <pasta-da-skill>/scripts/varredura-segredos.sh
# Saída: arquivo e padrão encontrado. Nunca imprime o valor suspeito.
# Código de saída: 0 limpo, 1 achado, 2 erro de uso.

set -u

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  echo "erro: rode dentro de um repositório git" >&2
  exit 2
fi

achados=0

# 1. Arquivos sensíveis staged
git diff --cached --name-only | while IFS= read -r f; do
  case "$f" in
    .env|.env.*)
      case "$f" in
        *.example|*.sample|*.template) ;;
        *) echo "BLOQUEADO arquivo sensível staged: $f" ;;
      esac ;;
    *.pem|*.key|*.p12|*.pfx|id_rsa|id_rsa.*|id_ed25519|id_ed25519.*|*credentials*.json)
      echo "BLOQUEADO arquivo sensível staged: $f" ;;
  esac
done > "${TMPDIR:-/tmp}/kaito-varredura-arquivos.$$"
if [ -s "${TMPDIR:-/tmp}/kaito-varredura-arquivos.$$" ]; then
  cat "${TMPDIR:-/tmp}/kaito-varredura-arquivos.$$"
  achados=1
fi
rm -f "${TMPDIR:-/tmp}/kaito-varredura-arquivos.$$"

# 2. Linhas adicionadas com cara de segredo (só nome do arquivo sai)
PADRAO='AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|xox[abprs]-[A-Za-z0-9-]{10,}|sk-[A-Za-z0-9_-]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|(senha|password|passwd|secret|token|api[_-]?key|chave)[A-Za-z_]*[[:space:]]*[:=][[:space:]]*[^[:space:]]{8,}'

achados_linhas=$(git diff --cached -U0 --no-color \
  | awk '/^\+\+\+ /{f=substr($0,7); next} /^\+/{print f "\t" substr($0,2)}' \
  | grep -E "$PADRAO" \
  | grep -vE 'process\.env|os\.environ|getenv|import\.meta\.env|\$\{?[A-Z_]+\}?' \
  | cut -f1 | sort | uniq -c)

if [ -n "$achados_linhas" ]; then
  echo "SUSPEITO (arquivo e quantidade de linhas; valor não exibido):"
  echo "$achados_linhas"
  achados=1
fi

if [ "$achados" -eq 0 ]; then
  echo "varredura limpa"
  exit 0
fi
echo "varredura FALHOU: remova o segredo, troque por variável de ambiente e rode de novo"
exit 1
