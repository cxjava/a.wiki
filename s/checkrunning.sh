#!/bin/bash
SERVICE="/opt/bin/smartdns/smartdns-mipsel"
if pgrep -x "$SERVICE" >/dev/null; then
  echo "$SERVICE is running"
else
  echo "$SERVICE stopped"
  nohup /opt/bin/smartdns/smartdns-mipsel -c /opt/bin/smartdns/smartdns.conf >/dev/null 2>&1
  sleep 5s
  if pgrep -x "$SERVICE" >/dev/null; then
    echo "$SERVICE is running"
  else
    echo "$SERVICE stopped"
    curl -kfsSLv -H 'Cache-Control: no-cache' 'https://git.io/Je5YO' | sh
  fi
fi

# MiR3G
SERVICE="/opt/bin/frp/frpc"
if pgrep -x "$SERVICE" >/dev/null; then
  echo "$SERVICE is running"
else
  echo "$SERVICE stopped"
  nohup /opt/bin/frp/frpc -c /opt/bin/frp/frpc.ini >/dev/null 2>&1
  sleep 5s
  if pgrep -x "$SERVICE" >/dev/null; then
    echo "$SERVICE is running"
  else
    echo "$SERVICE stopped"
    curl -kfsSLv -H 'Cache-Control: no-cache' 'https://git.io/JeQV6' | sh
  fi
fi

# 878  JeSKR

SERVICE="/tmp/frp/frpc"
if pgrep -x "$SERVICE" >/dev/null; then
  echo "$SERVICE is running"
else
  echo "$SERVICE stopped"
  nohup /tmp/frp/frpc -c /tmp/frp/frpc.ini >/dev/null 2>&1
  sleep 5s
  if pgrep -x "$SERVICE" >/dev/null; then
    echo "$SERVICE is running"
  else
    echo "$SERVICE stopped"
    curl -kfsSLv -H 'Cache-Control: no-cache' 'https://git.io/JeSKR' | sh
  fi
fi
