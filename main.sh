#!/bin/bash
# Description: The script can quickly initialize Centos.
#--------------------------------------------------------------|
#   @Program    : Centos-init.sh                               |
#   @Author     : SimonMa   <simon@tomotoes.com>               |
#   @Date       : 2019-05-07                                   |
#--------------------------------------------------------------|

function main(){
  source $SCRIPT_PATH/install/utils/main.sh
  source $SCRIPT_PATH/install/check/main.sh

  source $SCRIPT_PATH/install/update/main.sh
  source $SCRIPT_PATH/install/install/main.sh
  source $SCRIPT_PATH/install/software/main.sh
  source $SCRIPT_PATH/install/secure/main.sh
}

main
