FROM node:20-alpine AS build

WORKDIR /app

# Copy root and subproject package manifests
COPY package.json ./
COPY backend/package*.json ./backend/
COPY frontend/package*.json ./frontend/

# Install dependencies
RUN npm install --prefix backend --omit=dev
RUN npm install --prefix frontend

# Copy source
COPY backend/ ./backend/
COPY frontend/ ./frontend/

# Build React production bundle into frontend/dist
RUN npm run build --prefix frontend

EXPOSE 5000

ENV NODE_ENV=production
ENV PORT=5000
# No MongoDB in the container: skip the 2s connection attempt and use the embedded store.
# Set MONGO_URI and USE_IN_MEMORY_DB=false at runtime to use Atlas instead.
ENV USE_IN_MEMORY_DB=true

CMD ["node", "backend/server.js"]

