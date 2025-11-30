# Example Dockerfile for a Strapi app (demo)
FROM node:18-alpine
WORKDIR /usr/src/app

# Install dependencies
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile --production=false

# Copy sources
COPY . .

# Build if needed and expose default port
ENV NODE_ENV=production
EXPOSE 1337
CMD [ "node", "server.js" ]
