# Stage 1: Build the React app
FROM node:18-alpine AS builder
WORKDIR /app

# Node.js ko zyada memory (RAM + Swap) use karne ki limit dein
ENV NODE_OPTIONS="--max-old-space-size=1536"

COPY package*.json ./
RUN npm install --legacy-peer-deps --no-audit --no-fund
COPY . .
RUN npm run build:prod

# Stage 2: Serve with Nginx
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]