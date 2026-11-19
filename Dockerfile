# Use the Jazzy desktop image
FROM osrf/ros:jazzy-desktop-full

ARG USERNAME=rosuser
ARG USER_UID=1001
ARG USER_GID=$USER_UID
ARG ROS_WS=/ros2_ws

# Create user
RUN groupadd --gid $USER_GID $USERNAME && \
	useradd --uid $USER_UID --gid $USER_GID -m $USERNAME && \
	usermod -aG dialout $USERNAME

# Setup ros2 workspace
RUN mkdir -p $ROS_WS/src && \
	chown -R $USERNAME:$USERNAME $ROS_WS
WORKDIR $ROS_WS

# Install some useful packages
RUN apt-get update && \
	apt-get install -y --no-install-recommends \
	tree \
	vim \
	ros-jazzy-joint-state-publisher-gui \
	ros-jazzy-ros2-control \
	ros-jazzy-ros2-controllers \
	ros-jazzy-gz-ros2-control \
	ros-jazzy-gz-ros2-control-demos \
	&& rm -rf /var/lib/apt/lists/*

# Change user and add stuff to their bashrc
USER $USERNAME
RUN echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
RUN echo "alias .w='source /ros2_ws/install/setup.bash && echo -E "\\e[36mWorkspace sourced\\e[0m"'\n\
alias cbs='colcon build --symlink-install'\n\ 
alias cbspkg='cbs --packages-select'\n\
export GZ_SIM_RESOURCE_PATH=$GZ_SIM_RESOURCE_PATH:/ros2_ws/install/spider_capstone_description/share/" >> ~/.bashrc
RUN echo "clear" >> ~/.bashrc
