# Use official Node.js image
FROM node:18

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the app
COPY . .

# Expose port (adjust if your app uses a different port)
EXPOSE 3000

# Command to run the app
CMD ["npm", "start"]

