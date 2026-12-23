FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev && npm uninstall --no-save --omit=dev eslint-plugin-jest nodemon

FROM alpine:3.21 AS run
WORKDIR /app
RUN apk add --no-cache nodejs && adduser -D node
ENV NODE_ENV=production
COPY --from=build /app/node_modules ./node_modules
COPY . .
USER node
EXPOSE 3000
CMD ["node", "index.js"]
