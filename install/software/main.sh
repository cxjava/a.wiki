#!/bin/bash

function installBBR(){
	logTip $FUNCNAME
	wget --no-check-certificate https://github.com/teddysun/across/raw/master/bbr.sh && chmod +x bbr.sh && ./bbr.sh
	logSuccess "bbr has installed."
}

function main() {
	configVim

	configShadowSocks
	cat <<EOF
+-------------------------------------------------+
|               software is done                  |
+-------------------------------------------------+
EOF

}

main
