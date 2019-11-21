#!/usr/bin/env bash
#
# Auto install soft for me
#

red='\033[0;31m'
green='\033[0;32m'
yellow='\033[0;33m'
plain='\033[0m'

cur_dir=$(pwd)

clear_iptables() {
  sudo iptables -P INPUT ACCEPT
  sudo iptables -P FORWARD ACCEPT
  sudo iptables -P OUTPUT ACCEPT
  sudo iptables -F
  sudo iptables --list
}

install_crontab() {
  if crontab -l | grep "Je6fx"; then
    echo -e "${yellow}restart job already installed!!${plain}"
  else
    echo -e "${green}add restart job!${plain}"
    cat <(crontab -l) <(echo "30 02 * * * curl -fsSL -H 'Cache-Control: no-cache' -k -v 'https://git.io/Je6fx' | sh >> /tmp/restart.log") | crontab -
    crontab -l
    echo -e "${green}add restart job successfully!${plain}"
  fi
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

install_gost() {
  if [ ! -f ~/gost/gost ]; then
    cd ~
    mkdir ~/gost
    cd ~/gost
    wget -qO- $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'linux_amd64[.]tar[.]gz' | head -n 1 | cut -d '"' -f 4) | tar xvz
    mv gost_*_linux_amd64/gost gost
    rm -rf gost_*_linux_amd64
    chmod +x ~/gost/gost
    ~/gost/gost -V
    echo -e "${green}install gost successfully!${plain}"
  else
    echo -e "${yellow}gost already installed!!${plain}"
  fi
}

install_brook() {
  if [ ! -f ~/brook/brook ]; then
    cd ~
    mkdir ~/brook
    cd ~/brook
    wget -N --no-check-certificate $(curl -s https://api.github.com/repos/txthinking/brook/releases | grep browser_download_url | grep 'brook' | head -n 1 | cut -d '"' -f 4)
    chmod +x ~/brook/brook
    ~/brook/brook -v
    echo -e "${green}install brook successfully!${plain}"
  else
    echo -e "${yellow}brook already installed!!${plain}"
  fi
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

install_ss() {
  if [ ! -f ~/shadowsocks/rust-ss-server ]; then
    cd ~
    mkdir ~/shadowsocks
    cd ~/shadowsocks
    wget -qO- $(curl -s https://api.github.com/repos/shadowsocks/shadowsocks-rust/releases | grep browser_download_url | grep 'linux-musl[.]tar[.]xz' | head -n 1 | cut -d '"' -f 4) | tar xvJ
    rm sslocal ssurl ssdns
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
net.ipv4.tcp_tw_recycle = 0
net.ipv4.tcp_fin_timeout = 30
net.ipv4.tcp_keepalive_time = 1200
net.ipv4.ip_local_port_range = 10000 65000
net.ipv4.tcp_max_syn_backlog = 8192
net.ipv4.tcp_max_tw_buckets = 5000
net.ipv4.tcp_fastopen = 3
net.ipv4.tcp_mem = 25600 51200 102400
net.ipv4.tcp_rmem = 4096 87380 67108864
net.ipv4.tcp_wmem = 4096 65536 67108864
net.ipv4.tcp_mtu_probing = 1' >>/etc/sysctl.conf
    sysctl -p
    echo -e "${green}install rust-ss-server successfully!${plain}"
  else
    echo -e "${yellow}rust-ss-server already installed!!${plain}"
  fi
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

install_udp2raw() {
  if [ ! -f ~/udp2raw/udp2raw ]; then
    cd ~
    mkdir ~/udp2raw
    cd ~/udp2raw
    wget https://github.com/wangyu-/udp2raw-tunnel/releases/download/20181113.0/udp2raw_binaries.tar.gz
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

clear_iptables
install_crontab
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
