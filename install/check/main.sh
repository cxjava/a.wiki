#!/bin/bash

function checkPrivilege() {
  logTip $FUNCNAME
  if [[ $(whoami) != "root" ]]; then
    logFail " Only root can run it. "
    exit 1
  fi
	logSuccess "The user permissions accords with a condition!"
}
function checkNetwork() {
  logTip $FUNCNAME
  ping www.baidu.com -c 2 &>/dev/null
  if [[ $? -ne 0 ]]; then
    logFail "Network connection failed."
    exit 1
  fi
	logSuccess "Network accords with a condition"
}

function main() {
  checkPrivilege
  checkNetwork
  cat <<EOF
+-------------------------------------------------+
|               check is done                     |
+-------------------------------------------------+
EOF
}

main
