#!/bin/bash
function main(){
	git clone https://github.com/cxjava/a.wiki.git a.wiki
	SCRIPT_PATH=$(pwd)"/a.wiki"
	chmod +x $SCRIPT_PATH/main.sh
	source $SCRIPT_PATH/main.sh
}
main
