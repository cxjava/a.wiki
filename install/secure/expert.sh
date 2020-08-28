function updateSSHPort() {
	logTip $FUNCNAME
	cp /etc/ssh/sshd_config /etc/ssh/sshd.bak
	while true; do
		read -p "Please enter ssh port number: " Port
		if [[ -n "$Port" ]]; then
			if ((Port <= 65535 && Port >= 1024)); then
				break
			else
				echo "Ports can only be pure numbers within 1024-65535."
			fi
		else
			Port="22"
			break
		fi
	done

	echo "PermitRootLogin yes" >>/etc/ssh/sshd_config
	echo "Port $Port" >>/etc/ssh/sshd_config
	if [[ "$OS_VERSION" -eq 7 ]]; then
		firewall-cmd --zone=public --add-port=$Port/tcp --permanent
	else
		iptables -I INPUT -p tcp --dport $Port -j ACCEPT
	fi
	logSuccess "Port has updated."
}

function useKeyLogin() {
	logTip $FUNCNAME
	[ ! -d ~/.ssh ] && mkdir -p ~/.ssh/
	chmod 700 ~/.ssh/
	read -p "Please paste your public key: " publicKey
	echo $publicKey >~/.ssh/authorized_keys
	chmod 600 ~/.ssh/authorized_keys

	read -p "Do you want to prohibit password login? [N/n for rejection]: " wantProhibitPassordLogin
	if [[ $wantProhibitPassordLogin == "N" || $wantProhibitPassordLogin == "n" ]]; then
		logSuccess "KeyLogin has set."
		return
	fi

	logSuccess "KeyLogin has set."
}

function banPasswordLogin(){
	logTip $FUNCNAME
	sed -i s/"PasswordAuthentication yes"/"PasswordAuthentication no"/g /etc/ssh/sshd_config
	sed -i s/"PermitEmptyPasswords yes"/"PermitEmptyPasswords no"/g /etc/ssh/sshd_config
	sed -i s/"UsePAM yes"/"UsePAM no"/g /etc/ssh/sshd_config
	cat >>/etc/ssh/sshd_config <<EOF
RSAAuthentication yes
PubkeyAuthentication yes
AuthorizedKeysFile ~/.ssh/authorized_keys
EOF
	logSuccess "PasswordLogin has banned."
}

function main() {
	read -p "Do you want to update ssh port? [N/n for rejection]: " wantUpdateSSHPort
	if [[ $wantUpdateSSHPort != "N" && $wantUpdateSSHPort != "n" ]]; then
		updateSSHPort
	fi

	read -p "Do you want to use key login? [N/n for rejection]: " wantUseKeyLogin
	if [[ $wantUseKeyLogin != "N" && $wantUseKeyLogin != "n" ]]; then
		useKeyLogin
	fi

		read -p "Do you want to ban password login? [N/n for rejection]: " wantBanPassword
	if [[ $wantBanPassword != "N" && $wantBanPassword != "n" ]]; then
		banPasswordLogin
	fi

}

main
