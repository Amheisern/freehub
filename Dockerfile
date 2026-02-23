###########
# FreeHub #
###########
# Upgrade: Rails 7.1 with Ruby 3.2

FROM ruby:3.2.2

LABEL maintainer="Alon Salant <alon@salant.org>"

RUN apt-get update && apt-get install -y \
    default-mysql-client \
    default-libmysqlclient-dev \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g yarn

RUN mkdir -p /app
WORKDIR /app

COPY Gemfile ./
RUN bundle install --jobs 20 --retry 5

COPY . ./

EXPOSE 3000

CMD ["bin/rails", "server", "-b", "0.0.0.0", "-p", "3000"]
