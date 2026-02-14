FROM ruby:3.2

# Instalar dependências do sistema
RUN apt-get update -qq && \
    apt-get install -y \
    nodejs \
    npm \
    postgresql-client \
    libpq-dev \
    libvips \
    && rm -rf /var/lib/apt/lists/*

# Diretório de trabalho
WORKDIR /app

# Copiar Gemfile
COPY Gemfile Gemfile.lock ./

# Instalar gems
RUN bundle install

# Copiar código
COPY . .

# Pré-compilar assets (opcional, descomente se necessário)
# RUN RAILS_ENV=production bundle exec rails assets:precompile

# Expor porta
EXPOSE 3000

# Comando padrão
CMD ["rails", "server", "-b", "0.0.0.0"]
