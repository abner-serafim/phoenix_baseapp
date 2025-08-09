# Use uma imagem oficial do Elixir como base
FROM elixir:1.16-alpine

# Instale ferramentas essenciais para o Phoenix e para o healthcheck
RUN apk add --no-cache inotify-tools mysql-client nodejs npm build-base git

# Defina o diretório de trabalho dentro do container
WORKDIR /app

# Instale o Hex e o Rebar3
RUN mix local.hex --force && \
    mix local.rebar --force

# Copie os arquivos de dependência. Isso otimiza o cache do Docker.
COPY mix.* ./
RUN mix deps.get
RUN mix deps.compile

# Copie o resto do código da aplicação
COPY . .

# Comando padrão para desenvolvimento (pode ser sobrescrito)
CMD ["mix", "phx.server"]
