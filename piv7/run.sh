#!/usr/bin/env bash
#
# Auto install soft for pi
# export http_proxy=http://192.168.123.91:1087;export https_proxy=http://192.168.123.91:1087;
# sudo -u pi /home/pi/gosuv/gosuv start-server
#
killall() {
  ~/gosuv/gosuv shutdown
  kill -9 $(ps -ef | grep clash | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep kcptun | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep gost | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep gosuv | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep aria2c | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep aria2c-go | grep -v grep | awk '{print $2}')
}

main() {
  echo $(date)

  nohup ~/gosuv/gosuv shutdown >/dev/null 2>&1 &
  nohup ~/supervisor/supervisord -c supervisor.conf -d >> /tmp/supervisor.log &

  ps aux | grep 'kcptun\|clash\|gost\|gosuv'

  nohup ~/gosuv/gosuv start-server >/dev/null 2>&1 &

  echo $(date)

  sleep 3

  ps aux | grep 'kcptun\|clash\|gost\|gosuv'
}

killall
main
