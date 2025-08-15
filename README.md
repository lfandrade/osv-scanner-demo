# OSV-Scanner Demo (Python + Node)

Documentação detalhado em: https://www.notion.so/Guia-de-Refer-ncia-OSV-Scanner-v2-250fb967ef2280e79568e0e767b15419

Este pacote contém dois projetos **intencionalmente vulneráveis** para demonstração do OSV-Scanner:

- `python/` com `requirements.txt` (Flask 1.0, Jinja2 2.11.2, MarkupSafe 1.1.1, urllib3 1.25.9, requests 2.19.1)
- `node/` com `package.json` usando `lodash 4.17.15`

---

## 📌 Sobre as versões do OSV-Scanner
O OSV-Scanner já teve duas versões principais:
- **v1** – comandos diretos (`--lockfile`, `--recursive`), menos recursos e mais mensagens ruidosas.
- **v2** – **versão atual** e foco desta demo:
  - Novo subcomando `scan`
  - Melhor tratamento de `.gitignore`/repositórios Git
  - Controle de verbosidade (`--verbosity`)
  - Saída consistente (`--format json`, `--output`)
  - Melhor suporte a múltiplos ecossistemas

---

## ⚙️ Pré-requisitos
- **OSV-Scanner v2** instalado:
```bash
# macOS (Homebrew)
brew install osv-scanner
brew upgrade osv-scanner  # garante a versão mais recente

# Linux (binário)
curl -L https://github.com/google/osv-scanner/releases/latest/download/osv-scanner_linux_amd64 -o osv-scanner
chmod +x osv-scanner
sudo mv osv-scanner /usr/local/bin

# Go (alternativa)
go install github.com/google/osv-scanner/cmd/osv-scanner@latest