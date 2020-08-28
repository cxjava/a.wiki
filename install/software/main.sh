#!/bin/bash

function installFail2ban(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install fail2ban ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi
  sudo apt-get install -y fail2ban
  sudo systemctl start fail2ban
  sudo systemctl enable fail2ban
  echo "
[sshd]
enabled = true
filter  = sshd
port    = $Port
logpath = /var/log/auth.log
maxretry = 3" >> /etc/fail2ban/jail.local
  sudo systemctl restart fail2ban
  fail2ban-client status sshd

	logSuccess "fail2ban has installed."
}

function installCrontab(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to update crontab ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if crontab -l | grep "Je6fx"; then
    logSuccess "restart job already installed!!"
  else
    logTip " add restart job!"
    cat <(crontab -l) <(echo "30 03 * * * curl -kvfsSL -H 'Cache-Control: no-cache' 'https://git.io/Je6fx' | sh >> /tmp/restart.log") | crontab -
    crontab -l
    logSuccess "add restart job successfully!"
  fi
	logSuccess "crontab has updated."
}

function installGolang(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install Golang ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi
  if go version | grep "go version"; then
    logSuccess "go already installed!!"
  else
    cd ~/.zsh
    sudo wget -P ~/.zsh/ https://storage.googleapis.com/golang/getgo/installer_linux
    chmod +x ~/.zsh/installer_linux
    ~/.zsh/installer_linux
    source ~/.bash_profile
    source ~/.bashrc
    source ~/.zshrc
    go version
    logSuccess "install go successfully!"
  fi
	logSuccess "Golang has installed."
}

function installGost(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install gost  ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/gost/gost ]; then
    cd ~
    mkdir ~/gost
    cd ~/gost
    wget $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'linux-amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d gost-linux-amd64*
    mv gost-linux-amd64* ~/gost/gost
    chmod +x ~/gost/gost
    ~/gost/gost -V
    logSuccess "install gost successfully!"
  else
    logSuccess "gost already installed!!"
  fi

	logSuccess "gost has installed."
}

function installPingTunnel(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install pingtunnel ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/pingtunnel/pingtunnel ]; then
    cd ~
    mkdir ~/pingtunnel
    cd ~/pingtunnel
    wget $(curl -s https://api.github.com/repos/cxjava/pingtunnel/releases | grep browser_download_url | grep 'linux_amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d pingtunnel*
    mv pingtunnel* ~/pingtunnel/pingtunnel
    chmod +x ~/pingtunnel/pingtunnel
    ~/pingtunnel/pingtunnel -V
    logSuccess "install pingtunnel successfully!"
  else
    logSuccess "pingtunnel already installed!!"
  fi

	logSuccess "pingtunnel has installed."
}

function installBrook(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install brook ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/brook/brook ]; then
    cd ~
    mkdir ~/brook
    cd ~/brook
    wget -N --no-check-certificate $(curl -s https://api.github.com/repos/txthinking/brook/releases | grep browser_download_url | grep 'brook_linux_amd64' | head -n 1 | cut -d '"' -f 4)
    mv brook_linux_amd64 brook
    chmod +x ~/brook/brook
    ~/brook/brook -v
    logSuccess "install brook successfully!"
  else
    logSuccess "brook already installed!!"
  fi


	logSuccess "brook has installed."
}

function installFrp(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install frp ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/frp/frps ]; then
    cd ~
    mkdir ~/frp
    cd ~/frp
    wget -qO- $(curl -s https://api.github.com/repos/fatedier/frp/releases | grep browser_download_url | grep 'linux_amd64[.]tar[.]gz' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv frp_*_linux_amd64/frps frps
    rm -rf frp_*_linux_amd64
    chmod +x ~/frp/frps
    ~/frp/frps -v
    cat >~/frp/frps.ini <<EOF
[common]
bind_addr = 0.0.0.0
bind_port = 59950
kcp_bind_port = 59950
bind_udp_port = 59951
vhost_http_port = 28080
vhost_https_port = 28443
dashboard_port = 28081
dashboard_user = admin
dashboard_pwd = 2d85433ae0c16c1657e5cec229563af715a1610f
subdomain_host = freeheader.cf
privilege_token = 1e59eb0a6805e3cee7171c6c52cb3fa89b0151e0b2c76529cef593433be03e0b
EOF
    cat ~/frp/frps.ini
    logSuccess "install frps successfully!"
  else
    logSuccess "frps already installed!!"
  fi

	logSuccess "frp has installed."
}

function installSS(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install ss ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/shadowsocks/shadowsocks2 ]; then
    cd ~
    mkdir ~/shadowsocks
    cd ~/shadowsocks
    wget $(curl -s https://api.github.com/repos/cxjava/go-shadowsocks2/releases | grep browser_download_url | grep 'shadowsocks2-linux[.]gz' | head -n 1 | cut -d '"' -f 4)
    gzip -d shadowsocks2-linux.gz
    mv shadowsocks2-linux shadowsocks2
    chmod +x shadowsocks2
#    wget -qO- $(curl -s https://api.github.com/repos/shadowsocks/shadowsocks-rust/releases | grep browser_download_url | grep 'x86_64-unknown-linux-musl[.]tar[.]xz' | head -n 1 | cut -d '"' -f 4) | tar xvJ
#    rm sslocal ssurl ssdns sstunnel
#    mv ssserver rust-ss-server
#    chmod +x rust-ss-server
#    ~/shadowsocks/rust-ss-server -V
    logSuccess "install shadowsocks2 successfully!"
  else
    logSuccess "shadowsocks2 already installed!!"
  fi

	logSuccess "shadowsocks2 has installed."
}

function installMr2(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install mr2 ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/mr2/mr2 ]; then
    cd ~
    mkdir ~/mr2
    cd ~/mr2
    wget -N --no-check-certificate $(curl -s https://api.github.com/repos/txthinking/mr2/releases | grep browser_download_url | grep 'mr2_linux_amd64' | head -n 1 | cut -d '"' -f 4)
    mv mr2_linux_amd64 ~/mr2/mr2
    chmod +x ~/mr2/mr2
    ~/mr2/mr2 -v
    logSuccess "install mr2 successfully!"
  else
    logSuccess "mr2 already installed!!"
  fi

	logSuccess "mr2 has installed."
}
function installUPX(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install upx ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/upx/upx ]; then
    cd ~
    mkdir ~/upx
    cd ~/upx
    wget $(curl -s https://api.github.com/repos/upx/upx/releases | grep browser_download_url | grep 'amd64_linux[.]tar[.]xz' | head -n 1 | cut -d '"' -f 4)
    tar xf upx-*
    mv upx-*/upx .
    rm -rf upx-*
    chmod +x ~/upx/upx
    ~/upx/upx -v
    logSuccess "install upx successfully!"
  else
    logSuccess "upx already installed!!"
  fi

	logSuccess "upx has installed."
}
function installCaddy(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install caddy ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f /etc/init.d/caddy ]; then
    cd ~
    wget -N --no-check-certificate https://raw.githubusercontent.com/ToyoDAdoubi/doubi/master/caddy_install.sh && chmod +x caddy_install.sh && bash caddy_install.sh install tls.dns.cloudflare
    logSuccess "install caddy successfully!$"
  else
    logSuccess "caddy already installed$"
  fi

	logSuccess "caddy has installed."
}
function installKcpTun(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install kcptun ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/kcptun/kcptun ]; then
    cd ~
    mkdir ~/kcptun
    cd ~/kcptun
    wget $(curl -s https://api.github.com/repos/xtaci/kcptun/releases | grep browser_download_url | grep 'kcptun-linux-amd64' | head -n 1 | cut -d '"' -f 4)
    tar -zxvf kcptun-linux*
    rm kcptun-linux*
    rm client_linux_amd64
    mv server_linux_amd64 kcptun
    chmod +x ~/kcptun/kcptun
    ~/kcptun/kcptun -v
    logSuccess "install kcptun successfully!"
  else
    logSuccess "kcptun already installed!!"
  fi

	logSuccess "kcptun has installed."
}

function installUdp2raw(){
	logTip $FUNCNAME
	if [[ $INTERACTIVE == "Y" ]]; then
		read -p "Do you want to install udp2raw ? [N/n for rejection]: " wantInstallSoft
	fi
	if [[ $wantInstallSoft == "N" || $wantInstallSoft == "n" ]]; then
		return
	fi

	if [ ! -f ~/udp2raw/udp2raw ]; then
    cd ~
    mkdir ~/udp2raw
    cd ~/udp2raw
    wget https://github.com/wangyu-/udp2raw-tunnel/releases/download/20200818.0/udp2raw_binaries.tar.gz
    tar -zxvf udp2raw_binaries.tar.gz
    mv udp2raw_amd64 udp2raw
    rm udp2raw_*
    rm version.txt
    chmod +x ~/udp2raw/udp2raw
    ~/udp2raw/udp2raw --help
    logSuccess "install udp2raw successfully!"
  else
    logSuccess "udp2raw already installed!!"
  fi

	logSuccess "udp2raw has installed."
}

function main() {
	if [[ $INTERACTIVE == "Y" ]]; then
		cat <<EOF
Fail2ban Crontab Golang Gost PingTunnel Brook Frp SS Mr2 UPX Caddy KcpTun Udp2raw
EOF
		read -p "Do you want to install the above commonly used software? [N/n for rejection]: " wantInstallCommonSoft
	fi
	if [[ $wantInstallCommonSoft == "N" || $wantInstallCommonSoft == "n" ]]; then
		return
	fi

  installFail2ban
  installCrontab
  installGolang
  installGost
  installSS
  installKcpTun
  installUdp2raw
  installMr2
  installCaddy
  installUPX
  installFrp
  installPingTunnel
  installBrook
	cat <<EOF
+-------------------------------------------------+
|               software is done                  |
+-------------------------------------------------+
EOF

}

main
