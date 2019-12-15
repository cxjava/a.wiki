#!/bin/sh

echo "start frp!!"

FRP_DIR="/tmp/frp"
INI_PATH="${FRP_DIR}/frpc.ini"
EXE_PATH="${FRP_DIR}/frpc"
INI_URL="https://raw.githubusercontent.com/wiki/cxjava/a/frp/dir_878.ini"
#EXE_URL="https://github.com/cxjava/j2ee/releases/download/v0.0.2/frpc_mipsle"
#EXE_URL="https://user-gold-cdn.xitu.io/2019/12/15/16f08517495e86c0"
EXE_URL="https://qiniu.mdnice.com/6607c444a2dafd943186464e141822e7.jpeg"

force_kill() {
  echo "kill frpc"
  kill -9 $(pgrep -f "$EXE_PATH")
}

check_ini() {
  echo "check ini"
  if [ ! -f "$INI_PATH" ]; then
    echo "download ini"
    curl -Lvk "$INI_URL" --output "$INI_PATH"
  fi
}

force_update_ini() {
  echo "rm ini"
  rm -f "$INI_PATH"
  check_ini
}

check_exe() {
  echo "check frp exe"
  if [ ! -f "$EXE_PATH" ]; then
    echo "download frp exe"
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
  if [ ! -d "$FRP_DIR" ]; then
    echo "make dir"
    mkdir "$FRP_DIR"
  fi
}

force_update_dir() {
  echo "remove old folder!"
  rmdir "$FRP_DIR"
  check_dir
}

start() {
  echo "start frp"
  ("$EXE_PATH" -c "$INI_PATH" >/dev/null 2>&1) &
  pgrep -f "frp"
}

force_update() {
  echo "force update"
  force_kill
  force_update_dir
  force_update_ini
  force_update_exe
  start
}

main() {
  check_dir
  #  check_ini
  force_update_ini
  check_exe
  force_kill
  start
}

#force_update

#main
