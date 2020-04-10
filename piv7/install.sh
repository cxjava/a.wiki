#!/usr/bin/env bash
#
# Auto install soft for pi
# export http_proxy=http://192.168.123.91:1087;export https_proxy=http://192.168.123.91:1087;
#

red='\033[0;31m'
green='\033[0;32m'
yellow='\033[0;33m'
plain='\033[0m'

cur_dir=$(pwd)
ROOT_DIR="${HOME}"


reinstall_gosuv() {
  kill -9 $(ps -ef | grep gosuv | grep -v grep | awk '{print $2}')
  rm -rf ~/gosuv/
  install_gosuv
}

install_gosuv() {
  if [ ! -f ~/gosuv/gosuv ]; then
    cd ~
    mkdir ~/gosuv
    cd ~/gosuv
    wget -qO- $(curl -s https://api.github.com/repos/cxjava/gosuv/releases | grep browser_download_url | grep 'Linux_ARMv7[.]tar[.]gz' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv gosuv_*_Linux_ARMv7/gosuv ~/gosuv/
    rm -rf gosuv_*
    chmod +x ~/gosuv/gosuv
    ~/gosuv/gosuv -v
    mkdir -p ~/.gosuv/conf/
    rm -f ~/.gosuv/conf/programs.yml
    wget -O ~/.gosuv/conf/programs.yml https://raw.githubusercontent.com/wiki/cxjava/a/piv7/programs.yml
    cat ~/.gosuv/conf/programs.yml
    echo -e "${green}install gosuv successfully!${plain}"
  else
    echo -e "${yellow}gosuv already installed!!${plain}"
  fi
}


reinstall_brook() {
  rm -rf "${ROOT_DIR}/brook/"
  install_brook
}

install_brook() {
  if [ ! -f "${ROOT_DIR}/brook/brook" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/brook"
    cd "${ROOT_DIR}/brook"
    wget $(curl -s https://api.github.com/repos/txthinking/brook/releases | grep browser_download_url | grep 'brook_linux_arm7' | head -n 1 | cut -d '"' -f 4)
    mv brook_linux_arm7 "${ROOT_DIR}/brook/brook"
    chmod +x "${ROOT_DIR}/brook/brook"
    "${ROOT_DIR}/brook/brook" -v
    echo -e "${green}install brook successfully!${plain}"
  else
    echo -e "${yellow}brook already installed!!${plain}"
  fi
}

reinstall_dnscryptproxy() {
  kill -9 $(ps -ef | grep dnscrypt-proxy | grep -v grep | awk '{print $2}')
  rm -rf ~/dnscryptproxy/
  install_dnscryptproxy
}

install_dnscryptproxy() {
  if [ ! -f ~/dnscryptproxy/dnscrypt-proxy ]; then
    cd ~
    mkdir ~/dnscryptproxy
    cd ~/dnscryptproxy
    wget -qO- $(curl -s https://api.github.com/repos/DNSCrypt/dnscrypt-proxy/releases | grep browser_download_url | grep 'dnscrypt-proxy-linux_arm' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv linux-arm/dnscrypt-proxy ~/dnscryptproxy/
    rm -rf linux-arm
    chmod +x ~/dnscryptproxy/dnscrypt-proxy
    ~/dnscryptproxy/dnscrypt-proxy -version
    wget -O ~/dnscryptproxy/dnscrypt-proxy.toml https://raw.githubusercontent.com/wiki/cxjava/a/piv7/dnscrypt-proxy.toml
    wget -O ~/dnscryptproxy/update.sh https://raw.githubusercontent.com/wiki/cxjava/a/piv7/update.sh
    chmod +x ~/dnscryptproxy/update.sh
    ~/dnscryptproxy/update.sh
    echo -e "${green}install dnscryptproxy successfully!${plain}"
#    sudo setcap cap_net_bind_service=+eip ~/dnscryptproxy/dnscrypt-proxy
#    sudo setcap -r ~/dnscryptproxy/dnscrypt-proxy
  else
    echo -e "${yellow} dnscryptproxy installed!!${plain}"
  fi
}

reinstall_clash() {
  kill -9 $(ps -ef | grep clash | grep -v grep | awk '{print $2}')
  rm -rf ~/clash/
  rm -rf ~/.config/clash/
  install_clash
}

install_clash() {
  if [ ! -f ~/clash/clash ]; then
    cd ~
    mkdir ~/clash
    cd ~/clash
    wget $(curl -s https://api.github.com/repos/Dreamacro/clash/releases | grep browser_download_url | grep 'clash-linux-armv7' | head -n 1 | cut -d '"' -f 4)
    gzip -d clash-linux-armv7*
    mv clash-linux-armv7* ~/clash/clash
    chmod +x ~/clash/clash
    ~/clash/clash -v
    wget -O ~/clash/config.yaml https://raw.githubusercontent.com/wiki/cxjava/a/piv7/config.yaml
    wget -O ~/clash/Country.mmdb https://github.com/Dreamacro/maxmind-geoip/releases/latest/download/Country.mmdb
    wget -O ~/clash/ui.zip https://user-gold-cdn.xitu.io/2019/12/30/16f573d8303b68d5
    unzip -n ~/clash/ui.zip -d ~/clash/ui
    rm -f ~/clash/ui.zip
    echo -e "${green}install clash successfully!${plain}"
  else
    echo -e "${yellow}clash already installed!!${plain}"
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
    wget -qO- $(curl -s https://api.github.com/repos/xtaci/kcptun/releases | grep browser_download_url | grep 'kcptun-linux-arm7' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv client_linux_arm7 kcptun
    rm server_linux_arm7
    chmod +x ~/kcptun/kcptun
    ~/kcptun/kcptun -v
    echo -e "${green}install kcptun successfully!${plain}"
  else
    echo -e "${yellow}kcptun already installed!!${plain}"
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
    wget $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'gost-linux-armv7' | head -n 1 | cut -d '"' -f 4)
    gzip -d gost-linux-armv7*
    mv gost-linux-armv7* ~/gost/gost
    chmod +x ~/gost/gost
    ~/gost/gost -V
    echo -e "${green}install gost successfully!${plain}"
  else
    echo -e "${yellow}gost already installed!!${plain}"
  fi
}


reinstall_aria2c_go() {
  rm -rf "${ROOT_DIR}/aria2c/"
  install_aria2c_go
}

install_aria2c_go() {
  if [ ! -f "${ROOT_DIR}/aria2c/aria2c-go" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/aria2c"
    cd "${ROOT_DIR}/aria2c"
    wget -qO- $(curl -s https://api.github.com/repos/cxjava/AriaNg-go/releases | grep browser_download_url | grep 'Linux_ARMv7[.]tar[.]gz' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv AriaNg-go_*_Linux_ARMv7/AriaNg-go "${ROOT_DIR}/aria2c/aria2c-go"
    rm -rf AriaNg-go_*
    chmod +x "${ROOT_DIR}/aria2c/aria2c-go"
    wget -O "${ROOT_DIR}/aria2c/aria2c.conf" https://raw.githubusercontent.com/wiki/cxjava/a/piv7/aria2c.conf
    wget -O "${ROOT_DIR}/aria2c/aria2c" https://github.com/cxjava/a/releases/download/0.0.1/aria2c
    chmod +x "${ROOT_DIR}/aria2c/aria2c"
    "${ROOT_DIR}/aria2c/aria2c" -v
    "${ROOT_DIR}/aria2c/aria2c-go" version
    echo -e "${green}install aria2c-go successfully!${plain}"
  else
    echo -e "${yellow}aria2c-go already installed!!${plain}"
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
    wget https://github.com/wangyu-/udp2raw-tunnel/releases/download/20190716.test.0/udp2raw_binaries.tar.gz
    tar -zxvf udp2raw_binaries.tar.gz
    mv udp2raw_arm udp2raw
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
    echo " 介绍：安装pi环境"
    echo " 作者：cxjava"
    echo "========================="
    echo "1. 安装 gosuv/clash/kcptun/gost/aria2c "
    echo "2. 重装gosuv"
    echo "3. 重装clash"
    echo "4. 重装kcptun"
    echo "5. 重装gost"
    echo "6. 重装aria2c"
    echo "7. 重装brook"
    echo "0. 退出脚本"
    echo
    read -p "请输入数字:" num
    case "$num" in
    	1)
      install_gosuv
      install_clash
      install_kcptun
      install_gost
      install_aria2c_go
      ;;
      2)
      reinstall_gosuv
      ;;
      3)
      reinstall_clash
      ;;
      4)
      reinstall_kcptun
      ;;
      5)
      reinstall_gost
      ;;
      6)
      reinstall_aria2c_go
      ;;
      7)
      reinstall_brook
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

