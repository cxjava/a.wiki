#!/bin/sh

SERVICE="frp"
ROOT_DIR="/tmp/frp"
CONF_PATH="${ROOT_DIR}/frpc.ini"
EXE_PATH="${ROOT_DIR}/frpc"
CONF_URL="https://raw.githubusercontent.com/wiki/cxjava/a/frp/dir_878.ini"
EXE_URL="https://user-gold-cdn.xitu.io/2019/12/15/16f08517495e86c0"
#EXE_URL="https://qiniu.mdnice.com/6607c444a2dafd943186464e141822e7.jpeg"

echo "start $SERVICE!!"

force_kill() {
  echo "kill $SERVICE"
  kill -9 $(pgrep -f "$EXE_PATH")
}

check_conf() {
  echo "check $SERVICE config"
  if [ ! -f "$CONF_PATH" ]; then
    echo "download $SERVICE config"
    curl -Lvk "$CONF_URL" --output "$CONF_PATH"
  fi
}

force_update_conf() {
  echo "rm $SERVICE config"
  rm -f "$CONF_PATH"
  check_conf
}

check_exe() {
  echo "check $SERVICE exe"
  if [ ! -f "$EXE_PATH" ]; then
    echo "download $SERVICE exe"
    curl -Lvk "$EXE_URL" --output "$EXE_PATH"
    echo "chmod $SERVICE exe"
    chmod +x "$EXE_PATH"
  fi
}

force_update_exe() {
  echo "rm $SERVICE exe"
  rm -f "$EXE_PATH"
  check_exe
}

check_dir() {
  if [ ! -d "$ROOT_DIR" ]; then
    echo "make $SERVICE dir"
    mkdir -p "$ROOT_DIR"
  fi
}

force_update_dir() {
  echo "remove old $SERVICE folder!"
  rm -rf "$ROOT_DIR"
  check_dir
}

start() {
  echo "start $SERVICE"
  ("$EXE_PATH" -c "$CONF_PATH" >/dev/null 2>&1) &
  pgrep -f "$EXE_PATH"
}

force_update() {
  echo "force update $SERVICE"
  force_kill
  force_update_dir
  force_update_conf
  force_update_exe
  start
}

main() {
  check_dir
  #  check_conf
  force_update_conf
  check_exe
  force_kill
  start
}
check() {
  if pgrep -x "$EXE_PATH" >/dev/null; then
    echo "$EXE_PATH is running"
  else
    echo "$EXE_PATH stopped"
    nohup "$EXE_PATH" -c "$CONF_PATH" >/dev/null 2>&1
    sleep 5s
    if pgrep -x "$EXE_PATH" >/dev/null; then
      echo "$EXE_PATH is running"
    else
      echo "$EXE_PATH stopped"
      main
    fi
  fi
}
#force_update
# main
check
