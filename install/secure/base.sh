#!/bin/bash
function deleteOrLockUnnecessaryUsersAndGroups() {
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		cat <<EOF
passwd -l dbus
passwd -l nobody
passwd -l ftp
passwd -l mail
passwd -l shutdown
passwd -l halt
passwd -l operator
passwd -l sync
passwd -l adm
passwd -l lp
EOF
		read -p "Do you want to carry out the above orders? [N/n for rejection]: " wantDeleteUsersAndGroups
	fi
	if [[ $wantDeleteUsersAndGroups == "N" || $wantDeleteUsersAndGroups == "n" ]]; then
		return
	fi
	passwd -l dbus
	passwd -l nobody
	passwd -l ftp
	passwd -l mail
	passwd -l shutdown
	passwd -l halt
	passwd -l operator
	passwd -l sync
	passwd -l adm
	passwd -l lp
	logSuccess "UnnecessaryUsersAndGroups has locked/deleted."
}

function setPrivileges() {
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		cat <<EOF
	chattr +i /etc/passwd
	chattr +i /etc/shadow
	chattr +i /etc/group
	chattr +i /etc/gshadow
	chmod -R 700 /etc/rc.d/init.d/*
EOF
		read -p "Do you want to carry out the above orders? [N/n for rejection]: " wantSetPrivileges
	fi
	if [[ $wantSetPrivileges == "N" || $wantSetPrivileges == "n" ]]; then
		return
	fi
	chattr +i /etc/passwd
	chattr +i /etc/shadow
	chattr +i /etc/group
	chattr +i /etc/gshadow
	chmod -R 700 /etc/rc.d/init.d/*
	logSuccess "Privileges has set."
}

function closeIpv6() {
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to close Ipv6? [N/n for rejection]: " wantCloseIpv6
	fi
	if [[ $wantCloseIpv6 == "N" || $wantCloseIpv6 == "n" ]]; then
		return
	fi
	echo "net.ipv6.conf.all.disable_ipv6 = 1" >>/etc/sysctl.conf
	echo "net.ipv6.conf.default.disable_ipv6 = 1" >>/etc/sysctl.conf
	echo 1 >/proc/sys/net/ipv6/conf/all/disable_ipv6
	echo 1 >/proc/sys/net/ipv6/conf/default/disable_ipv6
	logSuccess "Ipv6 has closed."
}

function clearIptables() {
  logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to clear iptables? [N/n for rejection]: " wantTo
	fi
	if [[ $wantTo == "N" || $wantTo == "n" ]]; then
		return
	fi

  sudo iptables -P INPUT ACCEPT
  sudo iptables -P FORWARD ACCEPT
  sudo iptables -P OUTPUT ACCEPT
  sudo iptables -F
  sudo iptables --list

  sudo echo 'sudo iptables -P INPUT ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -P FORWARD ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -P OUTPUT ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -F' >> /etc/rc.local

  source ~/.bashrc
  source ~/.zshrc

  logSuccess "iptables has cleard."
}

function main() {
	deleteOrLockUnnecessaryUsersAndGroups
	setPrivileges
	closeIpv6
	clearIptables
}

main
