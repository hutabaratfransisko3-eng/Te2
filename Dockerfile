# Base image with Node.js and Python
FROM node:20-bullseye

# Install Python3
RUN apt-get update && \
    apt-get install -y python3 python3-pip

# Set working directory
WORKDIR /app

# Copy all project files
COPY . .

# Install Node.js dependencies
RUN npm install

# Start the app
CMD ["node", "bot.js"]
