# claude-config

Configuração portátil do Claude Code para reinstanciação em qualquer máquina.

## O que está aqui

```
claude-config/
├── hooks/
│   └── pre-commit        # Code review automático a cada commit (usa claude -p)
├── memory/
│   ├── MEMORY.md         # Índice de memórias globais
│   └── feedback_*.md     # Comportamentos aprendidos (ex: pedir aprovação antes de push)
├── setup.sh              # Script de instalação
└── README.md
```

> Memórias específicas de projeto (ex: `project_status.md` do TCC) ficam no próprio repositório do projeto — não aqui.

## Como reinstanciar numa nova máquina

### Pré-requisitos
- [Claude Code CLI](https://claude.ai/code) instalado (`claude --version`)
- Git configurado

### Instalação

```bash
# 1. Clone este repo
git clone https://github.com/kersbaumerHugo/claude-config ~/claude-config

# 2. Vá para o projeto onde quer ativar
cd ~/Projetos/tcc-solar-generation

# 3. Rode o setup
bash ~/claude-config/setup.sh
```

O script instala o hook e copia as memórias globais para `~/.claude/projects/<projeto>/memory/`.

## Como funciona o hook de code review

A cada `git commit` com arquivos `.py` staged, o hook:
1. Extrai o diff dos arquivos alterados
2. Envia para `claude -p` com prompt de code review
3. Exibe nota (X/10), aprovações, avisos e bloqueadores
4. Salva o resultado em `.code-reviews/review_YYYYMMDD_HHMMSS.md`

Em modo interativo, pergunta se deseja prosseguir com o commit.
Em modo não-interativo (CI), prossegue automaticamente.

## Adicionar a um novo projeto

O `setup.sh` pode ser rodado em qualquer repositório git — não é exclusivo do TCC.
