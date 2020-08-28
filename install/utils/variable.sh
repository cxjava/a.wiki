#!/bin/bash
ULIMIT=$(ulimit -n)
logSuccess ULIMIT=$ULIMIT

if [[ -z $INTERACTIVE || $INTERACTIVE != "Y" ]]; then
	read -p "Do you want to use interactive mode? [N/n for rejection]: " INTERACTIVE

	if [[ $INTERACTIVE != "N" && $INTERACTIVE != "n" ]]; then
		INTERACTIVE="Y"
	fi
fi
