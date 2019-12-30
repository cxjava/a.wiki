killall() {
  kill -9 $(ps -ef | grep clash | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep kcptun | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep gost | grep -v grep | awk '{print $2}')
  kill -9 $(ps -ef | grep gosuv | grep -v grep | awk '{print $2}')
}
main() {
  echo $(date)

  ps aux | grep 'kcptun\|clash\|gost\|gosuv'

  nohup ~/gosuv/gosuv start-server >/dev/null 2>&1 &

  nohup ~/kcptun/kcptun -l :59930 -t 127.0.0.1:59947 --key "3c8cb4b5d835c18394670149aea615b859cd9086" --crypt none --mode fast3 --nocomp >/dev/null 2>&1 &
  nohup ~/kcptun/kcptun -l :59931 -t 127.0.0.1:59948 --key "3c8cb4b5d835c18394670149aea615b859cd9086" --mode fast2 --nocomp >/dev/null 2>&1 &
  nohup ~/kcptun/kcptun -l :59932 -t 127.0.0.1:59949 --key "3c8cb4b5d835c18394670149aea615b859cd9086" --mode fast2 --nocomp >/dev/null 2>&1 &

  echo $(date)
}

main
