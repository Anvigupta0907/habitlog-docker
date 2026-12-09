
# 1. Start with a Node.js image
FROM node:20-alpine

# 2. Set the working directory
WORKDIR /app

# 3. Copy package files first
COPY package*.json ./

# 4. Install dependencies
RUN npm ci

# 5. Copy the remaining project files
COPY . .

# 6. Expose API port
EXPOSE 5000

# 7. Start the API
CMD ["node", "server.js"]
