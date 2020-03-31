wget --no-check-certificate https://github.com/teddysun/across/raw/master/bbr.sh && chmod +x bbr.sh && ./bbr.sh

uname -r
sysctl net.ipv4.tcp_available_congestion_control
sysctl net.ipv4.tcp_congestion_control
sysctl net.core.default_qdisc
lsmod | grep bbr

sudo iptables -P INPUT ACCEPT
  sudo iptables -P FORWARD ACCEPT
  sudo iptables -P OUTPUT ACCEPT
  sudo iptables -F
  sudo iptables --list

  sudo echo 'sudo iptables -P INPUT ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -P FORWARD ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -P OUTPUT ACCEPT' >> /etc/rc.local
  sudo echo 'sudo iptables -F' >> /etc/rc.local

  echo "ulimit -n 65535">> ~/.bashrc
  echo "ulimit -n 65535">> ~/.zshrc
  source ~/.bashrc
  source ~/.zshrc

cd ~
    mkdir ~/gost
    cd ~/gost
    wget $(curl -s https://api.github.com/repos/ginuerzh/gost/releases | grep browser_download_url | grep 'linux-amd64' | head -n 1 | cut -d '"' -f 4)
    gzip -d gost-linux-amd64*
    mv gost-linux-amd64* ~/gost/gost
    chmod +x ~/gost/gost
    ~/gost/gost -V

    cd ~
    mkdir ~/shadowsocks
    cd ~/shadowsocks
    wget -qO- $(curl -s https://api.github.com/repos/shadowsocks/shadowsocks-rust/releases | grep browser_download_url | grep 'linux-musl[.]tar[.]xz' | head -n 1 | cut -d '"' -f 4) | tar xvJ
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
