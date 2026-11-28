FROM node:24-bookworm-slim

RUN apt-get update

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm_config_build_from_source=true npm install --frozen-lockfile

# Copy the source and build the Next.js app
COPY . .
RUN npm run build

ENV NODE_ENV=production
EXPOSE 3000

CMD ["sh", "-c", "exec npx next start -H 0.0.0.0 -p ${PORT:-3000}"]