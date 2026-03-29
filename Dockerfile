FROM chatwoot/chatwoot:latest

WORKDIR /app
COPY . /app

ENV RAILS_ENV=production
ENV NODE_ENV=production
ENV SECRET_KEY_BASE=dummy

RUN rm -rf public/packs public/vite public/assets tmp/cache
RUN bundle install
RUN yarn install || npm install || pnpm install
RUN bundle exec rails assets:precompile
