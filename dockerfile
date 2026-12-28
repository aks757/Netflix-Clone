# Stage 1: Build the React app
FROM node:18-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm install --legacy-peer-deps

COPY . .
RUN npm run build:prod

# Stage 2: Serve with Nginx
FROM nginx:alpine
# Agar webpack output 'dist' ki jagah 'build' folder mein jata hai, to neeche 'dist' ko 'build' kar dein
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]