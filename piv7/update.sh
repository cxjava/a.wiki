wget -N https://github.com/felixonmars/dnsmasq-china-list/raw/master/accelerated-domains.china.conf
echo '# Converted from https://github.com/felixonmars/dnsmasq-china-list/blob/master/accelerated-domains.china.conf' >forwarding-rules.txt
echo '# https://github.com/felixonmars/dnsmasq-china-list' >>forwarding-rules.txt
echo '# Thanks to all contributors.' >>forwarding-rules.txt
echo '' >>forwarding-rules.txt
echo 'test.com 123.123.123.123' >>forwarding-rules.txt
echo '' >>forwarding-rules.txt
#cat accelerated-domains.china.conf | grep -v '^#server' | sed -e 's|/| |g' -e 's|^server= ||' | sed 's/114.114.114.114/114.114.114.114,223.5.5.5,119.29.29.29/g' >>forwarding-rules.txt
cat accelerated-domains.china.conf | grep -v '^#server' | sed -e 's|/| |g' -e 's|^server= ||' | sed 's/114.114.114.114/127.0.0.1:5553/g' >>forwarding-rules.txt

wget -N https://github.com/felixonmars/dnsmasq-china-list/raw/master/bogus-nxdomain.china.conf
echo '# Converted from https://github.com/felixonmars/dnsmasq-china-list/blob/master/bogus-nxdomain.china.conf' >ip-blacklist.txt
echo '# https://github.com/felixonmars/dnsmasq-china-list' >>ip-blacklist.txt
echo '# Thanks to all contributors.' >>ip-blacklist.txt
echo '' >>ip-blacklist.txt
cat bogus-nxdomain.china.conf | grep -v '^#bogus' | grep bogus-nxdomain | sed 's/bogus-nxdomain=//g' >>ip-blacklist.txt

wget -N https://github.com/missdeer/blocklist/raw/master/toblock-without-shorturl-optimized.lst
echo '# Converted from https://github.com/missdeer/blocklist/blob/master/toblock-without-shorturl-optimized.lst' >blacklist.txt
echo '# https://github.com/missdeer/blocklist' >>blacklist.txt
echo '# Thanks to all contributors.' >>blacklist.txt
echo '' >>blacklist.txt
echo 'ad.*' >>blacklist.txt
echo 'ad[0-9]*' >>blacklist.txt
echo 'ads.*' >>blacklist.txt
echo 'ads[0-9]*' >>blacklist.txt
cat toblock-without-shorturl-optimized.lst | grep -v '^#' | tr -s '\n' | tr A-Z a-z | grep -v '^ad\.' | grep -v -e '^ad[0-9]' | grep -v '^ads\.' | grep -v -e '^ads[0-9]' | rev | sort -n | uniq | rev >>blacklist.txt

wget -N https://github.com/googlehosts/hosts/raw/master/hosts-files/dnscrypt-proxy-cloaking.txt
echo '# Converted from https://github.com/googlehosts/hosts/blob/master/hosts-files/dnscrypt-proxy-cloaking.txt' >cloaking-rules.txt
echo '# https://github.com/googlehosts/hosts' >>cloaking-rules.txt
echo '# Thanks to all contributors.' >>cloaking-rules.txt
echo '' >>cloaking-rules.txt
echo 'test.com 111.111.22.33' >>cloaking-rules.txt
echo '' >>cloaking-rules.txt
cat dnscrypt-proxy-cloaking.txt >>cloaking-rules.txt

rm accelerated-domains.china.conf bogus-nxdomain.china.conf toblock-without-shorturl-optimized.lst dnscrypt-proxy-cloaking.txt


