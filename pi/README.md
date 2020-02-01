```

APT工具集使用的默认配置文件是/etc/apt/apt.conf，打开后发现文件默认是空文件。但是当我们设置了全局代理后，文件的内容变为：



cat /etc/apt/sources.list
deb http://mirrors.tuna.tsinghua.edu.cn/debian/ buster main non-free contrib
deb http://mirrors.tuna.tsinghua.edu.cn/debian-security buster/updates main
deb http://mirrors.tuna.tsinghua.edu.cn/debian/ buster-updates main non-free contrib
deb http://mirrors.tuna.tsinghua.edu.cn/debian/ buster-backports main non-free contrib
➜  ~



sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 04EE7237B7D453EC
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 648ACFD622F3D138
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys DCC9EFBF77E11517
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 112695A0E562B32A
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys AA8E81B4331F7F50

Acquire::http::proxy "http://192.168.123.91:1087";
Acquire::https::proxy "http://192.168.123.91:1087";


sudo apt-get -o Acquire::http::proxy="http://192.168.123.91:1087" upgrade

export http_proxy=http://192.168.123.91:1087;export https_proxy=http://192.168.123.91:1087;


sudo apt-get -c ~/apt_proxy.conf update -y

sudo apt-get -c ~/apt_proxy.conf upgrade -y
sudo apt-get -c ~/apt_proxy.conf dist-upgrade -y

#更新软件源列表
sudo apt-get update
#更新软件版本
sudo apt-get upgrade
sudo apt-get dist-upgrade

#更新系统内核
sudo rpi-update

export http_proxy=http://192.168.123.91:1087;export https_proxy=http://192.168.123.91:1087;

wget -O - https://github.com/OpenMediaVault-Plugin-Developers/installScript/raw/master/install | sudo bash


If sudo apt-get install -f <package-name> doesn't work, try aptitude:

sudo apt-get install aptitude
sudo aptitude install <package-name>


遇到同样的问题，最后参考这个帖子解决了。
大致思路
编辑  /var/lib/dpkg/status 文件
找到出问题的包名，状态应该是 half-installed
把这个包名对应的这一节删除掉。




```
