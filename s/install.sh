#!/usr/bin/env bash
#
# Auto install soft for me
#

red='\033[0;31m'
green='\033[0;32m'
yellow='\033[0;33m'
plain='\033[0m'

cur_dir=$(pwd)


init() {
  sudo apt-get update -y && sudo apt-get upgrade -y
  sudo apt-get install git wget curl zsh tcsh lsof sudo -y


  sudo -i
  passwd

  ubuntu@instance-20191029-2333:~$ sudo -i
  root@instance-20191029-2333:~# passwd
  Enter new UNIX password:
  Retype new UNIX password:
  passwd: password updated successfully
  root@instance-20191029-2333:~#

  sh -c "$(curl -fsSL https://raw.github.com/robbyrussell/oh-my-zsh/master/tools/install.sh)"

  mkdir ~/.zsh
  cd ~/.zsh
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.zsh/zsh-syntax-highlighting
  echo "source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >> ${ZDOTDIR:-$HOME}/.zshrc

  mkdir ~/.zsh
  cd ~/.zsh
  git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
  echo "source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ${ZDOTDIR:-$HOME}/.zshrc
  echo "alias up='sudo apt update -y && sudo apt upgrade -y && sudo apt full-upgrade -y && sudo apt autoremove -y'" >> ${ZDOTDIR:-$HOME}/.zshrc

  mkdir /root/.ssh
  chmod 700 /root/.ssh
  touch /root/.ssh/authorized_keys
  chmod 600 /root/.ssh/authorized_keys

  chsh -s $( which zsh )

  sudo chsh -s $( which zsh )


  wget --no-check-certificate https://github.com/teddysun/across/raw/master/bbr.sh && chmod +x bbr.sh && ./bbr.sh

  uname -r
  sysctl net.ipv4.tcp_available_congestion_control
  sysctl net.ipv4.tcp_congestion_control
  sysctl net.core.default_qdisc
  lsmod | grep bbr

  sudo apt update -y
  sudo apt upgrade -y
  sudo apt full-upgrade -y
  sudo apt autoremove -y


  # https://docs.docker.com/engine/install/ubuntu/
  curl -fsSL https://get.docker.com -o get-docker.sh
  sudo sh get-docker.sh

  sudo curl -L "https://github.com/docker/compose/releases/download/1.29.1/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
  sudo chmod +x /usr/local/bin/docker-compose
  sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose
  docker-compose --version

  curl https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash
  echo "alias lzd='lazydocker'" >> ${ZDOTDIR:-$HOME}/.zshrc
  source ~/.zshrc




  export VPN_SERVER_WG_PORT=59991

  wget https://github.com/teddysun/across/raw/master/wireguard.sh && chmod +x wireguard.sh && ./wireguard.sh


  wget https://raw.githubusercontent.com/complexorganizations/wireguard-manager/master/wireguard-server.sh && chmod +x wireguard-server.sh && ./wireguard-server.sh


  #停止firewall
  systemctl stop firewalld.service

  #禁止firewall开机启动
  systemctl disable firewalld.service

  #关闭iptables
  service iptables stop

  #去掉iptables开机启动
  chkconfig iptables off

  sudo locale-gen en_US.UTF-8


  echo "export VPN_SERVER_WG_PORT=59991" >> ~/.zshrc

  echo "export LANGUAGE=en_US.UTF-8
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8">> ~/.zshrc

  sed -i 's/ZSH_THEME="robbyrussell"/ZSH_THEME="ys"/g' ~/.zshrc
  source ~/.zshrc

  apt-get -y remove wireguard wireguard-dkms wireguard-tools

  rm -f /usr/bin/wg
  rm -f /usr/bin/wg-quick
  rm -f /usr/share/man/man8/wg.8
  rm -f /usr/share/man/man8/wg-quick.8
  modprobe -r wireguard
  rm -fr /etc/wireguard

  cat /etc/wireguard/wg0.conf
  cat /etc/wireguard/wg0_client

  sed 's/要被取代的字串/新的字串/g'

  hostname o111 or o222  or gcp

  # 一个分布式二进制软件包管理器
  curl -L https://git.io/getnami | bash && sleep 6 && exec -l $SHELL

  # Jinbe可以添加开机自动启动命令
  nami install github.com/txthinking/jinbe

  jinbe /root/cleariptables.sh

  #Joker可以将进程变成守护进程.
  nami install github.com/txthinking/joker


  jinbe brook server -l :9999 -p password

  jinbe joker brook server -l :9999 -p password

}

clear_iptables() {
  sudo iptables --list
  sudo iptables -P INPUT ACCEPT
  sudo iptables -P FORWARD ACCEPT
  sudo iptables -P OUTPUT ACCEPT
  sudo iptables -F
  sudo iptables --list

touch /root/cleariptables.sh
chmod +x /root/cleariptables.sh
sudo echo '#!/bin/sh' >> /root/cleariptables.sh
sudo echo '' >> /root/cleariptables.sh
sudo echo 'sudo iptables -F' >> /root/cleariptables.sh
sudo echo 'sudo iptables -X' >> /root/cleariptables.sh
sudo echo 'sudo iptables -t nat -F' >> /root/cleariptables.sh
sudo echo 'sudo iptables -t nat -X' >> /root/cleariptables.sh
sudo echo 'sudo iptables -t mangle -F' >> /root/cleariptables.sh
sudo echo 'sudo iptables -t mangle -X' >> /root/cleariptables.sh
sudo echo 'sudo iptables -P INPUT ACCEPT' >> /root/cleariptables.sh
sudo echo 'sudo iptables -P FORWARD ACCEPT' >> /root/cleariptables.sh
sudo echo 'sudo iptables -P OUTPUT ACCEPT' >> /root/cleariptables.sh
sudo echo 'sudo iptables-save > /etc/iptables/rules.v4' >> /root/cleariptables.sh
sudo echo 'sudo iptables --list' >> /root/cleariptables.sh


sudo echo '/root/cleariptables.sh' >> /etc/rc.local
cat /etc/rc.local

  sudo echo 'sudo iptables -P INPUT ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -P FORWARD ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -P OUTPUT ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -F' >> /etc/rc.local
  sudo echo 'exit 0' >> /etc/rc.local

  echo "ulimit -n 65535">> ~/.bashrc
  echo "ulimit -n 65535">> ~/.zshrc
  source ~/.bashrc
  source ~/.zshrc
}

change_ssh_port() {
  cat /etc/ssh/sshd_config
  echo 'Port 22' >> /etc/ssh/sshd_config
  echo 'Port 49909' >> /etc/ssh/sshd_config
  echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
  echo 'StrictModes yes' >> /etc/ssh/sshd_config
  echo 'PubkeyAuthentication yes' >> /etc/ssh/sshd_config
  echo 'PasswordAuthentication no' >> /etc/ssh/sshd_config
  cat /etc/ssh/sshd_config
  systemctl restart sshd
  systemctl restart sshd.service
  systemctl status sshd.service
  sudo apt-get install -y fail2ban
  sudo systemctl start fail2ban
  sudo systemctl enable fail2ban
  echo '
[sshd]
enabled = true
filter  = sshd
port    = 49909
# 这里的49909为你修改后的端口
logpath = /var/log/auth.log
maxretry = 3' >> /etc/fail2ban/jail.local
  sudo systemctl restart fail2ban
  fail2ban-client status sshd
}
install_crontab() {
  if crontab -l | grep "Je6fx"; then
    echo -e "${yellow}restart job already installed!!${plain}"
  else
    echo -e "${green}add restart job!${plain}"
    cat <(crontab -l) <(echo "30 20 * * * curl -kvfsSL -H 'Cache-Control: no-cache' 'https://git.io/Je6fx' | sh >> /tmp/restart.log") | crontab -
    crontab -l
    echo -e "${green}add restart job successfully!${plain}"
  fi
}

reinstall_golang() {
    rm -rf ~/.go/
    install_golang
}

install_golang() {
  if go version | grep "go version"; then
    echo -e "${yellow}go already installed!!${plain}"
  else
    echo -e "${green}install go!${plain}"
    cd ~
    sudo wget -P ~/ https://storage.googleapis.com/golang/getgo/installer_linux && chmod +x ~/installer_linux && ~/installer_linux
    source ~/.bash_profile
    source ~/.bashrc
    source ~/.zshrc
    go version
    echo -e "${green}install go successfully!${plain}"
  fi
}

reinstall_gost() {
  kill -9 $(ps -ef | grep gost | grep -v grep | awk '{print $2}')
  rm -rf ~/gost/
  install_gost
}

install_gost() {
  if [ ! -f ~/gost/gost ]; then
    cd ~
    mkdir ~/gost
    cd ~/gost
    wget $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'linux-amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d gost-linux-amd64*
    mv gost-linux-amd64* ~/gost/gost
    chmod +x ~/gost/gost
    ~/gost/gost -V
    echo -e "${green}install gost successfully!${plain}"
  else
    echo -e "${yellow}gost already installed!!${plain}"
  fi
}

install_pingtunnel() {
  if [ ! -f ~/pingtunnel/pingtunnel ]; then
    cd ~
    mkdir ~/pingtunnel
    cd ~/pingtunnel
    wget $(curl -s https://api.github.com/repos/cxjava/pingtunnel/releases | grep browser_download_url | grep 'linux_amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d pingtunnel*
    mv pingtunnel* ~/pingtunnel/pingtunnel
    chmod +x ~/pingtunnel/pingtunnel
    ~/pingtunnel/pingtunnel -V
    echo -e "${green}install pingtunnel successfully!${plain}"
  else
    echo -e "${yellow}pingtunnel already installed!!${plain}"
  fi
}

install_chisel() {
  if [ ! -f ~/chisel/chisel ]; then
    cd ~
    mkdir ~/chisel
    cd ~/chisel
    wget $(curl -s https://api.github.com/repos/jpillora/chisel/releases | grep browser_download_url | grep 'linux_amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d chisel*
    mv chisel* ~/chisel/chisel
    chmod +x ~/chisel/chisel
    ~/chisel/chisel -V
    echo -e "${green}install chisel successfully!${plain}"
  else
    echo -e "${yellow}chisel already installed!!${plain}"
  fi
}

reinstall_brook() {
  kill -9 $(ps -ef | grep brook | grep -v grep | awk '{print $2}')
  rm -rf ~/brook/
  install_brook
}

install_brook() {
  if [ ! -f ~/brook/brook ]; then
    cd ~
    mkdir ~/brook
    cd ~/brook
    wget -N --no-check-certificate $(curl -s https://api.github.com/repos/txthinking/brook/releases | grep browser_download_url | grep 'brook_linux_amd64' | head -n 1 | cut -d '"' -f 4)
    mv brook_linux_amd64 brook
    chmod +x ~/brook/brook
    ~/brook/brook -v
    echo -e "${green}install brook successfully!${plain}"
  else
    echo -e "${yellow}brook already installed!!${plain}"
  fi
}

reinstall_frp() {
  kill -9 $(ps -ef | grep frp | grep -v grep | awk '{print $2}')
  rm -rf ~/frp/
  install_frp
}

install_frp() {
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
    echo -e "${green}install frps successfully!${plain}"
  else
    echo -e "${yellow}frps already installed!!${plain}"
  fi
}

reinstall_v2ray_plugin() {
  kill -9 $(ps -ef | grep v2ray-plugin | grep -v grep | awk '{print $2}')
  rm ~/shadowsocks/v2ray-plugin
  install_v2ray_plugin
}

install_v2ray_plugin() {
  if [ ! -f ~/shadowsocks/v2ray-plugin ]; then
    cd ~
    mkdir ~/shadowsocks
    git clone https://github.com/shadowsocks/v2ray-plugin.git
    cd v2ray-plugin
    go mod download
    go build
    cp v2ray-plugin ~/shadowsocks/
    cp v2ray-plugin /usr/local/bin/
    cp v2ray-plugin /usr/bin/
    cd ~
    rm -rf ~/v2ray-plugin
    ~/shadowsocks/v2ray-plugin -version
    echo -e "${green}install v2ray-plugin successfully!${plain}"
  else
    echo -e "${yellow}v2ray-plugin already installed!!${plain}"
  fi
}

reinstall_ss() {
  kill -9 $(ps -ef | grep rust-ss-server | grep -v grep | awk '{print $2}')
  rm ~/shadowsocks/rust-ss-server
  install_ss
}

install_ss() {
  if [ ! -f ~/shadowsocks/rust-ss-server ]; then
    cd ~
    mkdir ~/shadowsocks
    cd ~/shadowsocks
    # wget $(curl -s https://api.github.com/repos/cxjava/go-shadowsocks2/releases | grep browser_download_url | grep 'shadowsocks2-linux[.]gz' | head -n 1 | cut -d '"' -f 4)
    # gzip -d shadowsocks2-linux.gz
    # mv shadowsocks2-linux shadowsocks2
    # chmod +x shadowsocks2
   wget -qO- $(curl -s https://api.github.com/repos/shadowsocks/shadowsocks-rust/releases | grep browser_download_url | grep 'x86_64-unknown-linux-musl[.]tar[.]xz' | head -n 1 | cut -d '"' -f 4) | tar xvJ
   rm sslocal ssurl ssdns sstunnel
   mv ssserver rust-ss-server
   chmod +x rust-ss-server
   ~/shadowsocks/rust-ss-server -V
    echo 'fs.file-max = 51200
net.core.rmem_max = 67108864
net.core.wmem_max = 67108864
net.core.netdev_max_backlog = 250000
net.core.somaxconn = 4096
net.ipv4.tcp_syncookies = 1
net.ipv4.tcp_tw_reuse = 1
net.ipv4.tcp_fin_timeout = 30
net.ipv4.tcp_keepalive_time = 1200
net.ipv4.ip_local_port_range = 10000 65000
net.ipv4.tcp_max_syn_backlog = 8192
net.ipv4.tcp_max_tw_buckets = 5000
net.ipv4.tcp_fastopen = 3
net.ipv4.tcp_mem = 25600 51200 102400
net.ipv4.tcp_rmem = 4096 87380 67108864
net.ipv4.tcp_wmem = 4096 65536 67108864
net.ipv4.tcp_mtu_probing = 1
net.core.rmem_default=67108864
net.core.wmem_default=67108864
net.ipv4.ip_forward = 1
net.core.netdev_max_backlog=2048 // proportional to -rcvwnd' >>/etc/sysctl.conf
    sysctl -p
    echo -e "${green}install rust-ss-server successfully!${plain}"
  else
    echo -e "${yellow}rust-ss-server already installed!!${plain}"
  fi
}

reinstall_mr2() {
  kill -9 $(ps -ef | grep mr2 | grep -v grep | awk '{print $2}')
  rm -rf ~/mr2/
  install_mr2
}

install_mr2() {
  if [ ! -f ~/mr2/mr2 ]; then
    cd ~
    mkdir ~/mr2
    cd ~/mr2
    wget -N --no-check-certificate $(curl -s https://api.github.com/repos/txthinking/mr2/releases | grep browser_download_url | grep 'mr2' | head -n 1 | cut -d '"' -f 4) chmod +x ~/mr2/mr2
    chmod +x ~/mr2/mr2
    ~/mr2/mr2 -v
    echo -e "${green}install mr2 successfully!${plain}"
  else
    echo -e "${yellow}mr2 already installed!!${plain}"
  fi
}

install_upx() {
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
    echo -e "${green}install upx successfully!${plain}"
  else
    echo -e "${yellow}upx already installed!!${plain}"
  fi
}

install_caddy() {
  if [ ! -f /etc/init.d/caddy ]; then
    cd ~
    wget -N --no-check-certificate https://raw.githubusercontent.com/ToyoDAdoubi/doubi/master/caddy_install.sh && chmod +x caddy_install.sh && bash caddy_install.sh install tls.dns.cloudflare
    echo -e "${green}install caddy successfully!${plain}"
  else
    echo -e "${yellow}caddy already installed${plain}"
  fi
}

reinstall_kcptun() {
  kill -9 $(ps -ef | grep kcptun | grep -v grep | awk '{print $2}')
  rm -rf ~/kcptun/
  install_kcptun
}

install_kcptun() {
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
    echo -e "${green}install kcptun successfully!${plain}"
  else
    echo -e "${yellow}kcptun already installed!!${plain}"
  fi
}

reinstall_udp2raw() {
  kill -9 $(ps -ef | grep udp2raw | grep -v grep | awk '{print $2}')
  rm -rf ~/udp2raw/
  install_udp2raw
}

install_udp2raw() {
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
    echo -e "${green}install udp2raw successfully!${plain}"
  else
    echo -e "${yellow}udp2raw already installed!!${plain}"
  fi
}

#开始菜单
start_menu(){
    clear
    echo "========================="
    echo " 介绍：安装基础环境"
    echo " 作者：cxjava"
    echo "========================="
    echo "1. 安装 golang/brook/gost/frp/v2ray_plugin/ss/upx/mr2/caddy/kcptun/udp2raw "
    echo "2. 清除iptables/change_ssh_port"
    echo "3. 添加定时重启脚本到crontab"
    echo "4. 重装golang"
    echo "5. 重装brook"
    echo "6. 重装gost"
    echo "7. 重装frp"
    echo "8. 重装v2ray plugin"
    echo "9. 重装ss"
    echo "10. 重装mr2"
    echo "11. 重装kcptun"
    echo "12. 重装udp2raw"
    echo "13. 重装gost/ss/kcptun"
    echo "14. 重装install_pingtunnel"
    echo "0. 退出脚本"
    echo
    read -p "请输入数字:" num
    case "$num" in
    	1)
      install_golang
      install_brook
      install_gost
      install_frp
      install_v2ray_plugin
      install_ss
      install_upx
      install_mr2
      install_caddy
      install_kcptun
      install_udp2raw
      ;;
      2)
      clear_iptables
      change_ssh_port
      ;;
      3)
      install_crontab
      ;;
      4)
      reinstall_golang
      ;;
      5)
      reinstall_brook
      ;;
      6)
      reinstall_gost
      ;;
      7)
      reinstall_frp
      ;;
      8)
      reinstall_v2ray_plugin
      ;;
      9)
      reinstall_ss
      ;;
      10)
      reinstall_mr2
      ;;
      11)
      reinstall_kcptun
      ;;
      12)
      reinstall_udp2raw
      ;;
      13)
      reinstall_gost
      reinstall_ss
      reinstall_kcptun
      ;;
      14)
      install_pingtunnel
      ;;
      0)
      exit 1
      ;;
      *)
      clear
      echo "请输入正确数字"
      sleep 5s
      start_menu
      ;;
    esac
}

start_menu

