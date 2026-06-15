# syntax=docker/dockerfile:1

# --- STAGE 1: Build & Dependencies (The Base) ---
FROM node:22-alpine AS builder
# Install native build tools required for node-gyp compilation (often needed for 3D/canvas libs)
RUN apk add --no-cache git python3 make g++
WORKDIR /src

# Step 1 & 2 from your guide: Clone and install packages
RUN git clone https://github.com/visualbruno/3DGenStudio.git .
RUN npm install

# --- STAGE 2: Development Target ---
FROM node:22-alpine AS development
WORKDIR /src
# Copy everything from the builder stage (node_modules + cloned repo source)
COPY --from=builder /src /src
ENV NODE_ENV=development
EXPOSE 3000
# Step 3 from your guide: Start the dev server
CMD ["npm", "run", "dev"]

# --- STAGE 3: Production Target ---
FROM node:22-alpine AS production
WORKDIR /src
# Copy everything from the builder stage, run the build step, and prune devDependencies
COPY --from=builder /src /src
RUN npm run build && npm prune --production
ENV NODE_ENV=production
EXPOSE 3000
# Update this to whatever the production start command is for 3DGenStudio (usually 'node dist/index.js' or 'npm run start')
CMD ["npm", "run", "start"]

