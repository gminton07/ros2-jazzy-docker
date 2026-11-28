#!/usr/bin/env bash

# Aliases
alias .w="source /ros2_ws/install/setup.bash && echo -e '\e[36mWorkspace sourced\e[0m'"
alias .ws="cd /ros2_ws"

# ENV Vars
export GZ_SIM_RESOURCE_PATH="$GZ_SIM_RESOURCE_PATH:/ros2_ws/install/spider_capstone_description/share/:/ros2_ws/install/spider_gazebo/share/spider_gazebo/models/"

# Other functions
# Colcon build family:
cb() {
	cd /ros2_ws/
	colcon build $@
	cd -
}

cbs() {
	cb --symlink-install $@
}

cbspkg() {
	cbs --packages-select $@
}

cc() {
	cd /ros2_ws
	rm -r build install

}
