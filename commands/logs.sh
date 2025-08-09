#!/bin/bash

# Exibe mensagem inicial
echo "Iniciando o Docker Compose em modo detach..."

# Roda o docker compose up -d
docker compose up -d

# Exibe mensagem de logs
echo "Exibindo logs do serviço... (Pressione CTRL+C para encerrar)"

# Escuta os logs do serviço
trap "echo 'Encerrando os serviços...'; docker compose down; exit" SIGINT

# docker compose logs -f
docker compose logs app -f
