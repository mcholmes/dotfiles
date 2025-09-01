# `a` with no arguments opens the current directory in VS Code Editor, otherwise
# opens the given location
function a() {
	if [ $# -eq 0 ]; then
		code .
	else
		code "$@"
	fi
}

# `o` with no arguments opens the current directory, otherwise opens the given
# location
function o() {
	if [ $# -eq 0 ]; then
		open .
	else
		open "$@"
	fi
}

# Create a new directory and enter it
function mkd() {
	mkdir -p "$@" && cd "$_"
}

# Create a new bootstrapped Python application
function createapp() {
	git clone https://github.com/mcholmes/python-bootstrap.git "$@" && \
	cd "$_" && \
	rm -rf .git && \
	git init
}

# Clean Docker containers, images and volumes
function dockerclean() {
	# -a: remove all unused images not just dangling ones
	# -f: do not prompt for confirmation
	# --volumes: prune volumes
	docker system prune -af --volumes
}

# Start an interactive Docker container with the present directory mounted
function dkr() {
	docker run -v "$(pwd):/workdir" -w /workdir -it --rm $@
}

# Build and run the Dockerfile at the current directory
function dockerhere() {
	local TAG=$(openssl rand -hex 12)
	DOCKER_CLI_HINTS=false docker build -qt $TAG . && dkr $TAG
}

# Turn WiFi off and on again to fix slow connections after sleep
function restartWifi() {
	networksetup -setairportpower airport off
	networksetup -setairportpower airport on
}

# List all Homebrew packages and the reasons they're installed
# https://www.thingy-ma-jig.co.uk/blog/22-09-2014/homebrew-list-packages-and-what-uses-them
function listHomebrew() {
	brew list -1 | while read cask; do echo -ne "\x1B[1;34m $cask \x1B[0m"; brew uses $cask --installed | awk '{printf(" %s ", $0)}'; echo ""; done
}