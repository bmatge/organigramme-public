# --- Étape build : compile le site statique (démo + plugin Grist) ---
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build:pages
# index racine -> redirige vers /demo/ pour que `/` réponde 200 (moniteur Kuma)
RUN cp index.html pages/index.html

# --- Étape serve : nginx statique (port 80, contrat spawn) ---
FROM nginx:alpine
COPY --from=build /app/pages /usr/share/nginx/html
EXPOSE 80
