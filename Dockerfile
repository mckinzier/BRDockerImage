# Step 1: Choose a base image
FROM node:16

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy package.json into container
COPY package.json .

# Step 4: Install application dependencies
RUN npm install

# Step 5: Copy application code
COPY . .

# Step 6: Expose the port 3000
EXPOSE 3000

# Step 7: Define the command to run the application
CMD ["npm", "start"]