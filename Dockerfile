# Build Stage
FROM node:18-alpine

# Set the working directory
WORKDIR /app

# Install build dependencies for native modules
RUN apk add --no-cache python3 make g++

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all code
COPY . .

# Run build
RUN npm run build

# Expose Port 3000
EXPOSE 3000

# Start command
CMD ["npm", "run", "start:prod"]
