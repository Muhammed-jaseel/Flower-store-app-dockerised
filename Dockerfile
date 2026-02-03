# Stage 1: Build the React application
FROM node:14-alpine AS client-build
WORKDIR /app/client
COPY flowers-store/package.json flowers-store/package-lock.json ./
RUN npm install
COPY flowers-store/ .
RUN npm run build

# Stage 2: Helper to setup server and copy client build
FROM node:16-alpine
WORKDIR /app

# Setup Server
COPY Server/package.json Server/package-lock.json ./
RUN npm install --production
COPY Server/ .

# Copy built React app from Stage 1 to Server's public directory
COPY --from=client-build /app/client/build ./public

EXPOSE 5000

CMD ["node", "index.js"]
