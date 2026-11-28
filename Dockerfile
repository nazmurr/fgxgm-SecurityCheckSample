FROM node:24.22.3-alpine3.24

ENV NODE_ENV=production
WORKDIR /app

COPY server/package.json server/package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY server/index.js ./
COPY public ./public

ENV PORT=8080
EXPOSE 8080

USER node

CMD [ "node", "index.js" ]
