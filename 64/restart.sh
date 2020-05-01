kill -9 $(ps -ef | grep gosuv | grep -v grep | awk '{print $2}')
kill -9 $(ps -ef | grep gost | grep -v grep | awk '{print $2}')
kill -9 $(ps -ef | grep brook | grep -v grep | awk '{print $2}')
kill -9 $(ps -ef | grep clash | grep -v grep | awk '{print $2}')
kill -9 $(ps -ef | grep kcptun | grep -v grep | awk '{print $2}')
kill -9 $(ps -ef | grep udp2raw | grep -v grep | awk '{print $2}')

sudo iptables -L -n -v

sudo nohup /root/gosuv start-server -c /root/.gosuv/conf/config.yml >/dev/null 2>&1 &

sudo iptables -L -n -v
