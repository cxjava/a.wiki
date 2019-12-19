#!/bin/sh
SERVICE="smartdns"
ROOT_DIR="/opt/bin/smartdns"
CONF_PATH="${ROOT_DIR}/smartdns.conf"
EXE_PATH="${ROOT_DIR}/smartdns-mipsel"
CONF_URL="https://raw.githubusercontent.com/wiki/cxjava/a/s/smartdns.conf"
EXE_URL="https://user-gold-cdn.xitu.io/2019/12/18/16f19a7acba13644"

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
