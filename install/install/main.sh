#!/bin/bash
function installCommonSoft() {
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		cat <<EOF
git wget curl zsh tcsh lsof
EOF
		read -p "Do you want to install the above commonly used software? [N/n for rejection]: " wantInstallCommonSoft
	fi
	if [[ $wantInstallCommonSoft == "N" || $wantInstallCommonSoft == "n" ]]; then
		return
	fi
	sudo apt-get update -y && sudo apt-get upgrade -y
	apt-get install git wget curl zsh tcsh lsof -y

	sh -c "$(curl -fsSL https://raw.github.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"

  mkdir ~/.zsh
  cd ~/.zsh
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.zsh/zsh-syntax-highlighting
  echo "source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >> ${ZDOTDIR:-$HOME}/.zshrc

  mkdir ~/.zsh
  cd ~/.zsh
  git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
  echo "source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ${ZDOTDIR:-$HOME}/.zshrc

  chsh -s $( which zsh )

  sudo chsh -s $( which zsh )
  #停止firewall
  systemctl stop firewalld.service

  #禁止firewall开机启动
  systemctl disable firewalld.service

  #关闭iptables
  service iptables stop

  #去掉iptables开机启动
  chkconfig iptables off

  sudo locale-gen en_US.UTF-8
  sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="ys"/g' ~/.zshrc

  cat >>~/.zshrc <<EOF

export LANGUAGE=en_US.UTF-8
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# 查看当前时间
alias now='date "+%Y-%m-%d %H:%M:%S"'

alias reboot='sudo /sbin/reboot'
alias poweroff='sudo /sbin/poweroff'
alias halt='sudo /sbin/halt'
alias shutdown='sudo /sbin/shutdown'

# 自动创建父目录
alias mkdir='mkdir -pv'

# 查看文件/目录大小
alias size='f(){ du -sh $1* | sort -hr; }; f'

# 开放端口
alias portopen='f(){ /sbin/iptables -I INPUT -p tcp --dport $1 -j ACCEPT; }; f'
# 关闭端口
alias portclose='f(){ /sbin/iptables -I INPUT -p tcp --dport $1 -j DROP; }; f'

# 解压
alias untar='tar xvf '

EOF
  logSuccess "Zsh has config."
	logSuccess "CommonSoft has installed"
}

function installBBR(){
	logTip $FUNCNAME
	wget --no-check-certificate https://github.com/teddysun/across/raw/master/bbr.sh && chmod +x bbr.sh && ./bbr.sh
	logSuccess "bbr has installed."
}

function main() {
	if [[ $ONLY_CONFIG == "Y" || $ONLY_SECURE == "Y" ]]; then
		return
	fi
	installCommonSoft
	installBBR
	cat <<EOF
+-------------------------------------------------+
|               install is done                   |
+-------------------------------------------------+
EOF
}

main
