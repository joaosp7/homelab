#!/bin/bash

# Script para iniciar todos os serviços do homelab

echo "Iniciando todos os serviços do homelab..."

# Itera sobre todas as pastas no diretório atual
for dir in */ ; do
    # Verifica se existe um docker-compose.yml dentro da pasta
    if [ -f "$dir/docker-compose.yml" ]; then
        echo "========================================="
        echo "Subindo serviços na pasta: $dir"
        cd "$dir"
        
        # Alerta de segurança: previne erro se o arquivo .env faltar
        if [ -f ".env.example" ] && [ ! -f ".env" ]; then
            echo "⚠️  AVISO: O arquivo .env não foi encontrado em $dir, mas .env.example existe!"
            echo "Por favor, crie o arquivo .env (ex: cp .env.example .env) com suas credenciais."
            echo "Pulando $dir por enquanto..."
            cd ..
            continue
        fi

        # Executa o comando em background (detached mode)
        docker compose up -d
        
        cd ..
    fi
done

echo "========================================="
echo "Processo finalizado!"
