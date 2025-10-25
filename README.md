# Next.js Todo Application

This Todo application, built with Next.js, allows users to efficiently manage tasks by adding, deleting, and viewing todos. Completed tasks are marked with a strikethrough and updated accordingly. React Toastify integration provides real-time notifications for all CRUD operations, ensuring immediate feedback for user actions.

# Docker Setup

## Pull Required Images

    docker pull mongo    
    
    docker pull mongo-express

## Check Images and Networks

    docker images
    
    docker network ls

## Create a Docker Network

    docker network create mongo-network

## Run MongoDB Container

    docker run -d -p 27017:27017 --name mongodb --network mongo-network -e MONGO_INITDB_ROOT_USERNAME=admin -e MONGO_INITDB_ROOT_PASSWORD=password mongo

## Run Mongo Express Container

    docker run -d -p 8081:8081 --name mongo-express --network mongo-network \
    -e ME_CONFIG_MONGODB_ADMINUSERNAME=admin \
    -e ME_CONFIG_MONGODB_ADMINPASSWORD=password \
    -e ME_CONFIG_MONGODB_SERVER=mongodb mongo-express

  Access Mongo Express at: http://localhost:8081

# Using Docker Compose

    docker-compose -f docker-compose.yml up
    
    docker-compose -f docker-compose.yml down

# Build App with Docker

    docker-compose up --build
