killall() {
  kill -9 $(ps -ef | grep shadowsocks2 | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep rust-ss-server | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep v2ray-plugin | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep gost | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep brook | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep frps | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep mr2 | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep kcptun | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep udp2raw | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep geph-exit | grep -v grep | awk '{print $2}')
  kill -9 $(lsof -i | grep :599 | grep -v grep)
}
main() {
  echo $(date)


  sudo iptables -P INPUT ACCEPT
  sudo iptables -P FORWARD ACCEPT
  sudo iptables -P OUTPUT ACCEPT
  sudo iptables -F
  sudo iptables -X
  sudo iptables -t nat -F
  sudo iptables -t nat -X
  sudo iptables -t mangle -F
  sudo iptables -t mangle -X
  sudo iptables -t raw -F
  sudo iptables -t raw -X
  sudo iptables -L -n -v

  killall
  service caddy stop
  wg-quick down wg0

  echo $(date)
  ps aux | grep '599\|caddy\|frps\|v2ray\|rust-ss-server\|gost\|brook\|kcptun\|shadowsocks2'
  service caddy status
  echo $(date)

#  service caddy start

#  nohup ~/shadowsocks/rust-ss-server -m xchacha20-ietf-poly1305 -k K5cF778F63443579 -s 0.0.0.0:59947 >/dev/null 2>&1 &
#  nohup ~/shadowsocks/rust-ss-server -m chacha20-ietf-poly1305 -k K5cF778F63443579 -s 0.0.0.0:59948 >/dev/null 2>&1 &
#  nohup ~/shadowsocks/rust-ss-server -m aes-128-gcm -k K5cF778F63443579 -s 0.0.0.0:59949 >/dev/null 2>&1 &

  nohup ~/shadowsocks/shadowsocks2 -s 'ss://AEAD_CHACHA20_POLY1305:K5cF778F63443579@:59947' >/dev/null 2>&1 &
  nohup ~/shadowsocks/shadowsocks2 -s 'ss://AEAD_CHACHA20_POLY1305:K5cF778F63443579@:59948' >/dev/null 2>&1 &
  nohup ~/shadowsocks/shadowsocks2 -s 'ss://AEAD_AES_128_GCM:K5cF778F63443579@:59949' >/dev/null 2>&1 &

  nohup ~/gost/gost -L=h2://:59980 -L=quic://:59981 -L=kcp://:59982 -L=ssh://:59983 -L=h2c://:59984 -L=:59985 >/dev/null 2>&1 &

  nohup ~/kcptun/kcptun -l :59930 -t 127.0.0.1:59947 --rcvwnd 2048 --sndwnd 2048 --key 94670149aea615b8 --crypt salsa20 --mode fast3 --nocomp --tcp >/dev/null 2>&1 &
  nohup ~/kcptun/kcptun -l :59931 -t 127.0.0.1:59948 --rcvwnd 2048 --sndwnd 2048 --key 94670149aea615b8 --crypt salsa20 --mode fast2 --nocomp --tcp >/dev/null 2>&1 &
  nohup ~/kcptun/kcptun -l :59932 -t 127.0.0.1:59949 --rcvwnd 2048 --sndwnd 2048 --key 94670149aea615b8 --crypt salsa20 --mode fast --nocomp --tcp >/dev/null 2>&1 &

  nohup ~/kcptun/kcptun -l :59937 -t 127.0.0.1:59960 --rcvwnd 2048 --sndwnd 2048 --crypt none --mode fast --nocomp --tcp >/dev/null 2>&1 &

  nohup ~/kcptun/kcptun -l :59938 -t 127.0.0.1:59984 --rcvwnd 2548 --sndwnd 2548 --key 94670149aea615b8 --crypt salsa20 --mode fast --nocomp --tcp >/dev/null 2>&1 &
  nohup ~/kcptun/kcptun -l :59939 -t 127.0.0.1:59984 --rcvwnd 3548 --sndwnd 3548 --key 94670149aea615b8 --crypt salsa20 --mode normal --nocomp --tcp >/dev/null 2>&1 &

#  kill -9 $(ps -ef | grep udp2raw | grep -v grep | awk '{print $2}')
#  kill -9 $(lsof -i | grep :59939 | grep -v grep)
  nohup ~/udp2raw/udp2raw -s -l 0.0.0.0:59911 -r 127.0.0.1:59938 -k 94670149aea615b8 --fix-gro >/dev/null 2>&1 &
  nohup ~/udp2raw/udp2raw -s -l 0.0.0.0:59912 -r 127.0.0.1:59939 -k 94670149aea615b8 --fix-gro >/dev/null 2>&1 &
#  nohup ~/geph/geph-exit -keyfile ~/geph/keyfile.bin -singleHop :59938 >/dev/null 2>&1 &
#  nohup /home/pi/supervisor/supervisord -c /home/pi/supervisor/supervisor.conf -d >/dev/null 2>&1 &

  nohup ~/brook/brook server -l :59960 -p passw0rd1024 >/dev/null 2>&1 &

  nohup ~/pingtunnel/pingtunnel -type server -loglevel error -key 9467014986 >/dev/null 2>&1 &

  nohup ~/frp/frps -c ~/frp/frps.ini >/dev/null 2>&1 &

#  nohup ~/mr2/mr2 server -l :59970 -p 98a633889a1e9aadda46724eb15284b44782 >/dev/null 2>&1 &

  wg-quick up wg0

  sudo iptables -L -n -v

  sudo systemctl restart sshd
  sudo systemctl status sshd.service
  sudo systemctl restart fail2ban
  sudo fail2ban-client status sshd
  sudo iptables -L -n -v

  echo $(date)
  ps aux | grep '599\|caddy\|frps\|v2ray\|rust-ss-server\|gost\|brook\|kcptun\|shadowsocks2'
#  service caddy status
  wg
  echo $(date)
}

main
