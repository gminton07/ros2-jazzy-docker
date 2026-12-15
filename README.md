# Docker Container for ROS2 Jazzy Projects

Must have Docker Desktop and WSL (Windows) installed. Only build the image if you know whats happening.

Currently, submodule SpiderCapstoneRobot is included.

## Setup
```bash
docker volume create ros2-jazzy-ws
./.docker-open.sh -bud

# After first time, use
./.docker-open.sh -ud
```

## Custom Aliases
There are some custom shortcuts -- mostly for colcon build.
Use ``` myalias ``` inside the container to view.

## Volumes
Uses a Docker volume called "ros2-jazzy-ws" to hold colcon build caches.


## Scripts
- .bind-hardware.sh - Bind hardware modules from Windows to WSL using usbipd
- .docker-open.sh - Easily open interactive terminal in container. Can start/ stop container with flags
  - b: Build the image
  - u: (up) Start container and open interactive terminal
  - d: (down) Stop container if no more terminal sessions are open -- Not working right on Mac
  - h: Print help message

## Other Commands
- Create volume 
    - ``` docker volume create ros2-jazzy-ws ```

- Build container
    - ``` docker-compose up -d --build ```

- Start & enter container
    - ``` docker-compose up -d && docker-compose exec jazzy /bin/bash```

- Stop container
    - ``` docker-compose down ```

- Build image
    - Not necessary unless changing Dockerfile / docker-compose specs
    - ``` docker build --tag gminton07/ros2-jazzy-full:[tag] . && docker push gminton07/ros2-jazzy-full:[tag] ```
