FROM node:18-alpine AS builder
WORKDIR /app
COPY app/package*.json ./
COPY *.js .
RUN npm install

FROM node:18-alpine
RUN addgroup -S tummoc && adduser -S tummoc -G tummoc
WORKDIR /app
USER tummoc
COPY --from=builder /app /app
CMD ["node","server.js"]