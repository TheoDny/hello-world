# syntax=docker/dockerfile:1

FROM oven/bun:1.2 AS build

WORKDIR /app

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY . .

ARG VITE_TEST_MESSAGE=Hello from .env
ENV VITE_TEST_MESSAGE=${VITE_TEST_MESSAGE}

RUN bun run build

FROM nginx:1.27-alpine AS runtime

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]