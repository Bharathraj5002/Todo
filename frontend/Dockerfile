# Build stage
FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . . 
RUN npm run build

# Production stage
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html

# Make config folder and copy config & entrypoint
RUN mkdir -p /usr/share/nginx/html/config
COPY public/config/config.json /usr/share/nginx/html/config/config.json
COPY docker-entrypoint.sh /usr/share/nginx/html/docker-entrypoint.sh
RUN chmod +x /usr/share/nginx/html/docker-entrypoint.sh

ENTRYPOINT ["/usr/share/nginx/html/docker-entrypoint.sh"]

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
