#!/bin/bash

# ==============================================================================
# SCRIPT DE AUTOMAÇÃO: PUBLICAR SITE EDUCACIONAL NO GITHUB PAGES
# ==============================================================================
# Este script automatiza o upload do seu site para o GitHub e ativa o site online.
# Desenvolvido para: Prof. Marcelo de Andrade
# ==============================================================================

# CONFIGURAÇÕES (Preencha com seus dados se necessário)
GITHUB_USER="bigmarcelo"  # Seu nome de usuário do GitHub (baseado no seu e-mail)
REPO_NAME="aula-processos-agil" # Nome do repositório que será criado

echo "----------------------------------------------------------------"
echo "🚀 Iniciando automação de upload para o GitHub..."
echo "---------------------------------------------------------------"

# 1. Verificar se o Git está instalado
if ! command -v git &> /dev/null
then
    echo "❌ Erro: O Git não está instalado no seu computador."
    echo "Baixe em: https://git-scm.com/"
    exit
fi

# 2. Inicializar o repositório local
echo "📦 Inicializando pasta local do site..."
git init

# 3. Adicionar todos os arquivos (HTML, Vídeos, Podcasts, Imagens, PDFs)
echo "📂 Adicionando arquivos (index.html, mídias e documentos)..."
git add .

# 4. Criar o primeiro commit
echo "📝 Criando o commit inicial..."
git commit -m "Publicação inicial do site educacional - Semana 3"

# 5. Renomear a branch para main (padrão do GitHub)
git branch -M main

# 6. Conectar ao repositório remoto
# Nota: Você deve criar o repositório vazio no GitHub antes de rodar este comando
echo "🔗 Conectando ao repositório remoto no GitHub..."
git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git

echo "----------------------------------------------------------------"
echo "✅ Script preparado com sucesso!"
echo "----------------------------------------------------------------"
echo "PRÓXIMOS PASSOS PARA TORNAR O SITE PERMANENTE:"
echo "1. Crie um repositório VAZIO no seu GitHub chamado: $REPO_NAME"
echo "2. No terminal da pasta do seu site, execute o comando final:"
echo "   git push -u origin main"
echo ""
echo "3. No GitHub, vá em Settings > Pages e ative a branch 'main'."
echo "----------------------------------------------------------------"
echo "Seu site ficará online em: https://$GITHUB_USER.github.io/$REPO_NAME/"
echo "----------------------------------------------------------------"
