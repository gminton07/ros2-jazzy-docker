#!/usr/bin/env bash

# Open the ros2-jazzy docker container

usage () {
	local prog=${0##*/}
	cat <<-EOF
	Usage: $prog [options]

	Start a terminal session in the docker container.

	Options
	-b 	build image
	-u 	up, create and start container
	-d 	down, stop and remove container; will not happen if terminal instances still running
	-h 	start container with hardware config
	EOF
}

main () {
	# Parse options
	local opt OPTIND OPTARG
	local UP DOWN BUILD HARDWARE
	HARDWARE="-f docker-compose.yml"
	UP=false
	DOWN=false
	while getopts 'budhc' opt; do
		case "$opt" in
			b) BUILD="--build";;
			u) UP=true;;
			d) DOWN=true;;
			h) HARDWARE+=" -f docker-compose.hardware.yml";;
			c) HARDWARE+=" -f docker-compose.controller.yml";;
			?) usage >&2; return 1;;
		esac
	done
	shift "$(($OPTIND - 1))"

	# Work through options
	if [[ "$UP" == "true" ]]; then
		docker-compose $HARDWARE up -d $BUILD
	fi

	docker-compose exec jazzy bash

	if [[ "$DOWN" == "true" ]]; then
		# Count running exec processes
		ACTIVE_TERMINAL=$(pgrep -cf "docker.*exec jazzy bash")

		if [[ "$ACTIVE_TERMINAL" -gt 0 ]]; then
			echo "Detected $ACTIVE_TERMINAL other active session(s). Keeping container alive."
		else
			echo "All terminal sessions closed. Tearing down container..."
			docker-compose down
		fi
	fi

	

}

main "$@"
