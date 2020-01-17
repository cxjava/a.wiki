#!/usr/bin/env bash
#
# Auto install soft for pi
# export http_proxy=http://192.168.123.91:1087;export https_proxy=http://192.168.123.91:1087;
#

red='\033[0;31m'
green='\033[0;32m'
yellow='\033[0;33m'
plain='\033[0m'
ROOT_DIR="${HOME}/Public/Software"

mkdir -p "${ROOT_DIR}"

cur_dir=$(pwd)

reinstall_gosuv() {
  rm -rf "${ROOT_DIR}/gosuv/"
  install_gosuv
}

install_gosuv() {
  if [ ! -f "${ROOT_DIR}/gosuv/gosuv" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/gosuv/"
    cd "${ROOT_DIR}/gosuv"
    wget -qO- $(curl -s https://api.github.com/repos/cxjava/gosuv/releases | grep browser_download_url | grep 'macOS_64-bit[.]tar[.]gz' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv gosuv_*_macOS_64-bit/gosuv "${ROOT_DIR}/gosuv/"
    rm -rf gosuv_*
    chmod +x "${ROOT_DIR}/gosuv/gosuv"
    "${ROOT_DIR}/gosuv/gosuv" -v
    mkdir -p "${HOME}/.gosuv/conf/"
    rm -f "${HOME}/.gosuv/conf/programs.yml"
    wget -O "${HOME}/.gosuv/conf/programs.yml" https://raw.githubusercontent.com/wiki/cxjava/a/mac/programs.yml
    cat "${HOME}/.gosuv/conf/programs.yml"
    echo -e "${green}install gosuv successfully!${plain}"
  else
    echo -e "${yellow}gosuv already installed!!${plain}"
  fi
}

update_gosuv_conf() {
  rm -f "${HOME}/.gosuv/conf/programs.yml"
  curl -kfsSLv -H 'Cache-Control: no-cache' -o "${HOME}/.gosuv/conf/programs.yml" https://raw.githubusercontent.com/wiki/cxjava/a/mac/programs.yml
  cat "${HOME}/.gosuv/conf/programs.yml"
}

reinstall_clash() {
  rm -rf "${ROOT_DIR}/clash/"
  install_clash
}

install_clash() {
  if [ ! -f "${ROOT_DIR}/clash/clash" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/clash"
    cd "${ROOT_DIR}/clash"
    wget $(curl -s https://api.github.com/repos/Dreamacro/clash/releases | grep browser_download_url | grep 'clash-darwin-amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d clash-darwin-amd64*
    mv clash-darwin-amd64* "${ROOT_DIR}/clash/clash"
    chmod +x "${ROOT_DIR}/clash/clash"
    "${ROOT_DIR}/clash/clash" -v
    wget -O "${ROOT_DIR}/clash/config.yaml" https://raw.githubusercontent.com/wiki/cxjava/a/mac/config.yaml
    wget -O "${ROOT_DIR}/clash/Country.mmdb" https://github.com/Dreamacro/maxmind-geoip/releases/latest/download/Country.mmdb
    wget -O "${ROOT_DIR}/clash/ui.zip" https://user-gold-cdn.xitu.io/2019/12/30/16f573d8303b68d5
    unzip -n "${ROOT_DIR}/clash/ui.zip" -d "${ROOT_DIR}/clash/ui"
    rm -f "${ROOT_DIR}/clash/ui.zip"
    echo -e "${green}install clash successfully!${plain}"
  else
    echo -e "${yellow}clash already installed!!${plain}"
  fi
}

update_clash_conf() {
  rm -f "${ROOT_DIR}/clash/config.yaml"
  curl -kfsSLv -H 'Cache-Control: no-cache' -o "${ROOT_DIR}/clash/config.yaml" https://raw.githubusercontent.com/wiki/cxjava/a/mac/config.yml
  cat "${ROOT_DIR}/clash/config.yaml"
}

reinstall_kcptun() {
  rm -rf "${ROOT_DIR}/kcptun/"
  install_kcptun
}

install_kcptun() {
  if [ ! -f "${ROOT_DIR}/kcptun/kcptun" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/kcptun"
    cd "${ROOT_DIR}/kcptun"
    wget -qO- $(curl -s https://api.github.com/repos/xtaci/kcptun/releases | grep browser_download_url | grep 'kcptun-darwin-amd64' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv client_darwin_amd64 kcptun
    rm server_darwin_amd64
    chmod +x "${ROOT_DIR}/kcptun/kcptun"
    "${ROOT_DIR}/kcptun/kcptun" -v
    echo -e "${green}install kcptun successfully!${plain}"
  else
    echo -e "${yellow}kcptun already installed!!${plain}"
  fi
}

reinstall_gost() {
  rm -rf "${ROOT_DIR}/gost/"
  install_gost
}

install_gost() {
  if [ ! -f "${ROOT_DIR}/gost/gost" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/gost"
    cd "${ROOT_DIR}/gost"
    wget $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'gost-darwin-amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d gost-darwin-amd64*
    mv gost-darwin-amd64* "${ROOT_DIR}/gost/gost"
    chmod +x "${ROOT_DIR}/gost/gost"
    "${ROOT_DIR}/gost/gost" -V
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
    brew install aria2
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/aria2c"
    cd "${ROOT_DIR}/aria2c"
    wget -qO- $(curl -s https://api.github.com/repos/cxjava/AriaNg-go/releases | grep browser_download_url | grep 'macOS_64-bit[.]tar[.]gz' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv AriaNg-go_*_macOS_64-bit/AriaNg-go "${ROOT_DIR}/aria2c/aria2c-go"
    rm -rf AriaNg-go_*
    chmod +x "${ROOT_DIR}/aria2c/aria2c-go"
    "${ROOT_DIR}/aria2c/aria2c-go" -v
    wget -O "${ROOT_DIR}/aria2c/aria2c.conf" https://raw.githubusercontent.com/wiki/cxjava/a/mac/aria2c.conf
    echo -e "${green}install aria2c-go successfully!${plain}"
  else
    echo -e "${yellow}aria2c-go already installed!!${plain}"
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
    wget $(curl -s https://api.github.com/repos/txthinking/brook/releases | grep browser_download_url | grep 'brook_darwin_amd64' | head -n 1 | cut -d '"' -f 4)
    mv brook_darwin_amd64 "${ROOT_DIR}/brook/brook"
    chmod +x "${ROOT_DIR}/brook/brook"
    "${ROOT_DIR}/brook/brook" -v
    echo -e "${green}install brook successfully!${plain}"
  else
    echo -e "${yellow}brook already installed!!${plain}"
  fi
}

#开始菜单
start_menu() {
  clear
  echo "========================="
  echo " 介绍：安装mac环境"
  echo " 作者：cxjava"
  echo "========================="
  echo "1. 安装 gosuv/clash/kcptun/gost/aria2c-go/brook "
  echo "2. 重装gosuv"
  echo "21. update gosuv config"
  echo "3. 重装clash"
  echo "31. update clash config"
  echo "4. 重装kcptun"
  echo "5. 重装gost"
  echo "6. 重装aria2c-go"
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
    install_brook
    sleep 2s
    start_menu
    ;;
  21)
    update_gosuv_conf
    sleep 2s
    start_menu
    ;;
  2)
    reinstall_gosuv
    sleep 2s
    start_menu
    ;;
  3)
    reinstall_clash
    sleep 2s
    start_menu
    ;;
  31)
    update_clash_conf
    sleep 2s
    start_menu
    ;;
  4)
    reinstall_kcptun
    sleep 2s
    start_menu
    ;;
  5)
    reinstall_gost
    sleep 2s
    start_menu
    ;;
  6)
    reinstall_aria2c_go
    sleep 2s
    start_menu
    ;;
  7)
    reinstall_brook
    sleep 2s
    start_menu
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
