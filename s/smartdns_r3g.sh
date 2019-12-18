#!/bin/sh

echo "start smartdns!!"

ROOT_DIR="/opt/bin"
CONF_PATH="${ROOT_DIR}/smartdns.conf"
EXE_PATH="${ROOT_DIR}/smartdns-mipsel"
CONF_URL="https://raw.githubusercontent.com/wiki/cxjava/a/s/smartdns.conf"
EXE_URL="https://user-gold-cdn.xitu.io/2019/12/18/16f19a7acba13644"


force_kill() {
  echo "kill smartdns"
  kill -9 $(pgrep -f "$EXE_PATH")
}

check_conf() {
  echo "check config"
  if [ ! -f "$CONF_PATH" ]; then
    echo "download config"
    curl -Lvk "$CONF_URL" --output "$CONF_PATH"
  fi
}

force_update_conf() {
  echo "rm config"
  rm -f "$CONF_PATH"
  check_conf
}

check_exe() {
  echo "check smartdns exe"
  if [ ! -f "$EXE_PATH" ]; then
    echo "download smartdns exe"
    curl -Lvk "$EXE_URL" --output "$EXE_PATH"
    echo "chmod exe"
    chmod +x "$EXE_PATH"
  fi
}

force_update_exe() {
  echo "rm exe"
  rm -f "$EXE_PATH"
  check_exe
}

check_dir() {
  if [ ! -d "$ROOT_DIR" ]; then
    echo "make dir"
    mkdir "$ROOT_DIR"
  fi
}

force_update_dir() {
  echo "remove old folder!"
  rmdir "$ROOT_DIR"
  check_dir
}

start() {
  echo "start smartdns"
  ("$EXE_PATH" -c "$CONF_PATH" >/dev/null 2>&1) &
  pgrep -f "$EXE_PATH"
}

force_update() {
  echo "force update"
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

#force_update

# main