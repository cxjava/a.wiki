echo '==========='
ps aux |grep dnscrypt-proxy
echo '==========='
kill -9 $(ps -ef | grep dnscrypt-proxy | grep -v grep | awk '{print $2}')
nohup ./dnscrypt-proxy >/dev/null 2>&1 &
echo '==========='
sleep 1s
ps aux |grep dnscrypt-proxy
echo '==========='
tail -f dnscrypt-proxy.log
