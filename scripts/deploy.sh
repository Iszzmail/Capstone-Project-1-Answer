#!/bin/bash
IMAGE_NAME=$1
CONTAINER_NAME="capstone-app"
docker run -d --name $CONTAINER_NAME -p 80:80 $IMAGE_NAME
