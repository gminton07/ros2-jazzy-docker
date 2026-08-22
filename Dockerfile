# Use the Jazzy desktop image
FROM osrf/ros:jazzy-desktop-full

ARG USERNAME=rosuser
ARG USER_UID=1001
ARG USER_GID=$USER_UID
ARG ROS_WS=/ros2_ws

# Create user
RUN groupadd --gid $USER_GID $USERNAME && \
	useradd --uid $USER_UID --gid $USER_GID -m $USERNAME

# Setup ros2 workspace
RUN mkdir -p $ROS_WS/src && \
	chown -R $USERNAME:$USERNAME $ROS_WS
WORKDIR $ROS_WS

# Install some useful packages
RUN apt-get update && \
	apt-get install -y --no-install-recommends \
	tree \
	vim \
	ros-jazzy-ros2-control \
	ros-jazzy-ros2-controllers \
	&& rm -rf /var/lib/apt/lists/*
# ??? ROSDEP ???

# Image already has the entrypoint && CMD stuff
# I THINK

USER $USERNAME
RUN echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
RUN echo "alias .w='source /ros2_ws/install/setup.bash'\n \
alias cbs='colcon build --symlink-install'\n \
alias cbspkg='cbs --packages-select'\n" >> ~/.bashrc
