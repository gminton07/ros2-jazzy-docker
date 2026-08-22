# Docker Container for ROS2 Jazzy Projects

Must have Docker Desktop and WSL (Windows) installed. Only build the image if you know whats happening.

Currently, submodule SpiderCapstoneRobot is included.

## Commands
- Build image
    - Not necessary unless changing Dockerfile / docker-compose specs
    - ``` docker build --tag gminton07/ros2-jazzy-full:[tag] \ docker push gminton07/ros2-jazzy-full:[tag] ```

- Start container
    - ``` docker-compose up -d ```

- Enter container interactively
    - ``` docker-compose exec jazzy /bin/bash ```

- Stop container
    - ``` docker-compose down ```

## Volumes
Uses a Docker volume called "ros2-jazzy-ws" (that you must create) to hold colcon build caches.