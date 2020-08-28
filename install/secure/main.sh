#!/bin/bash
function main() {
	source $SCRIPT_PATH/install/secure/base.sh
	#TODO: test
#	source $SCRIPT_PATH/install/secure/user.sh
	source $SCRIPT_PATH/install/secure/expert.sh
	cat <<EOF
+-------------------------------------------------+
|               security is done                  |
+-------------------------------------------------+
EOF
}

main
