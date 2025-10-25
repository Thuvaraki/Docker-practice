# Use official Node.js image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all project files
COPY . .

# Expose Next.js default port
EXPOSE 3000

# Set environment variable for development
ENV NODE_ENV=development

# Run Next.js app in development mode
CMD ["npm", "run", "dev"]
