#!/usr/bin/env bash
#
# Auto install soft for me
#

CUR_DIR=$(pwd)
ROOT_DIR="${HOME}"

mkdir -p "${ROOT_DIR}"

reinstall_gosuv() {
  rm -rf "${ROOT_DIR}/gosuv/"
  install_gosuv
}

install_gosuv() {
  if [ ! -f "${ROOT_DIR}/gosuv/gosuv" ]; then
    cd "${ROOT_DIR}"
    mkdir -p "${ROOT_DIR}/gosuv/"
    cd "${ROOT_DIR}/gosuv"
    curl -sSL $(curl -s https://api.github.com/repos/cxjava/gosuv/releases | grep browser_download_url | grep 'linux_amd64[.]gz' | head -n 1 | cut -d '"' -f 4) | zcat > "${ROOT_DIR}/gosuv/gosuv"
    chmod +x "${ROOT_DIR}/gosuv/gosuv"
    "${ROOT_DIR}/gosuv/gosuv" -v
    mkdir -p "${HOME}/.gosuv/conf/"
    rm -f "${HOME}/.gosuv/conf/programs.yml"
    if [ ! -f "${CUR_DIR}/programs.yml" ]; then
      wget -O "${HOME}/.gosuv/conf/programs.yml" https://raw.githubusercontent.com/wiki/cxjava/a/64/programs.yml
    else
      cp "${CUR_DIR}/programs.yml" "${HOME}/.gosuv/conf/programs.yml"
    fi
    cat "${HOME}/.gosuv/conf/programs.yml"
    echo -e "install gosuv successfully!"
  else
    echo -e "gosuv already installed!"
  fi
}

update_gosuv_conf() {
  rm -f "${HOME}/.gosuv/conf/programs.yml"
  curl -kfsSLv -H 'Cache-Control: no-cache' -o "${HOME}/.gosuv/conf/programs.yml" https://raw.githubusercontent.com/wiki/cxjava/a/64/programs.yml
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
    wget $(curl -s https://api.github.com/repos/Dreamacro/clash/releases | grep browser_download_url | grep 'clash-linux-amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d clash-linux-amd64*
    mv clash-linux-amd64* "${ROOT_DIR}/clash/clash"
    chmod +x "${ROOT_DIR}/clash/clash"
    "${ROOT_DIR}/clash/clash" -v
    if [ ! -f "${CUR_DIR}/config.yaml" ]; then
      wget -O "${ROOT_DIR}/clash/config.yaml" https://raw.githubusercontent.com/wiki/cxjava/a/64/config.yaml
    else
      cp "${CUR_DIR}/config.yaml" "${ROOT_DIR}/clash/config.yaml"
    fi
    wget -O "${ROOT_DIR}/clash/Country.mmdb" https://github.com/Dreamacro/maxmind-geoip/releases/latest/download/Country.mmdb
    wget -O "${ROOT_DIR}/clash/ui.zip" https://user-gold-cdn.xitu.io/2019/12/30/16f573d8303b68d5
    unzip -n "${ROOT_DIR}/clash/ui.zip" -d "${ROOT_DIR}/clash/ui"
    rm -f "${ROOT_DIR}/clash/ui.zip"
    echo -e "install clash successfully!"
  else
    echo -e "clash already installed!!"
  fi
}

update_clash_conf() {
  rm -f "${ROOT_DIR}/clash/config.yaml"
  curl -kfsSLv -H 'Cache-Control: no-cache' -o "${ROOT_DIR}/clash/config.yaml" https://raw.githubusercontent.com/wiki/cxjava/a/64/config.yml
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
    wget -qO- $(curl -s https://api.github.com/repos/xtaci/kcptun/releases | grep browser_download_url | grep 'kcptun-linux-amd64' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv client_linux_amd64 kcptun
    rm server_linux_amd64
    chmod +x "${ROOT_DIR}/kcptun/kcptun"
    "${ROOT_DIR}/kcptun/kcptun" -v
    echo -e "install kcptun successfully!"
  else
    echo -e "kcptun already installed!!"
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
    curl -sSL $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'gost-linux-amd64' | head -n 1 | cut -d '"' -f 4) | zcat > "${ROOT_DIR}/gost/gost"
    chmod +x "${ROOT_DIR}/gost/gost"
    "${ROOT_DIR}/gost/gost" -V
    echo -e "install gost successfully!"
  else
    echo -e "gost already installed!!"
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
    wget $(curl -s https://api.github.com/repos/txthinking/brook/releases | grep browser_download_url | grep 'brook_linux_amd64' | head -n 1 | cut -d '"' -f 4)
    mv brook_linux_amd64 "${ROOT_DIR}/brook/brook"
    chmod +x "${ROOT_DIR}/brook/brook"
    "${ROOT_DIR}/brook/brook" -v
    echo -e "install brook successfully!"
  else
    echo -e "brook already installed!!"
  fi
}


reinstall_udp2raw() {
  rm -rf "${ROOT_DIR}/udp2raw/"
  install_udp2raw
}

install_udp2raw() {
  if [ ! -f "${ROOT_DIR}/udp2raw/udp2raw" ]; then
    cd "${ROOT_DIR}/"
    mkdir "${ROOT_DIR}/udp2raw/"
    cd "${ROOT_DIR}/udp2raw/"
    wget https://github.com/wangyu-/udp2raw-tunnel/releases/download/20190716.test.0/udp2raw_binaries.tar.gz
    tar -zxvf udp2raw_binaries.tar.gz
    mv udp2raw_amd64_hw_aes "${ROOT_DIR}/udp2raw/udp2raw"
    rm udp2raw_*
    rm version.txt
    chmod +x "${ROOT_DIR}/udp2raw/udp2raw"
    "${ROOT_DIR}/udp2raw/udp2raw" --help
    echo -e "install udp2raw successfully!"
  else
    echo -e "udp2raw already installed!!"
  fi
}

#开始菜单
start_menu() {

  echo "========================="
  echo " 介绍：安装mac环境"
  echo " 作者：cxjava"
  echo "========================="
  echo "1. 安装 gosuv/clash/kcptun/gost/brook/udp2raw "
  echo "2. 重装gosuv"
  echo "21. update gosuv config"
  echo "3. 重装clash"
  echo "31. update clash config"
  echo "4. 重装kcptun"
  echo "5. 重装gost"
  echo "6. 重装brook"
  echo "7. 重装udp2raw"
  echo "0. 退出脚本"
  echo
  read -p "请输入数字:" num
  case "$num" in
  1)
    install_gosuv
    install_clash
    install_kcptun
    install_gost
    install_brook
    install_udp2raw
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
    reinstall_brook
    sleep 2s
    start_menu
    ;;
  7)
    reinstall_udp2raw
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
