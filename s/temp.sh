#!/bin/bash

RELEASE_NAME=v0.1-$(date +%Y_%m_%d_%H:%M:%S)
ROOT_DIR="/home/admin"
LEDE_DIR="${ROOT_DIR}/lede"
GITHUB_RELEASE="https://github.com/cxjava/j2ee/releases/download/v0.0.1/github-release"
RASPBERRY4B_CONFIG="https://github.com/cxjava/j2ee/releases/download/v0.0.1/raspberry4b.config"

print_info() {
  echo "$(date +%Y%m%d_%H:%M:%S): $1"
}

install_github_release() {
  print_info "安装github release"
  wget -O "${ROOT_DIR}/github-release" "${GITHUB_RELEASE}"
  chmod +x "${ROOT_DIR}/github-release"
  print_info "成功安装github release"
}

git_clone_lede() {
  print_info "克隆 lede"
  git clone https://github.com/coolsnowwolf/lede "${LEDE_DIR}"
  print_info "成功克隆 lede"
  print_info "更新feeds"
  "${LEDE_DIR}/scripts/feeds" update -a
  "${LEDE_DIR}/scripts/feeds" install -a
  print_info "成功更新feeds"
}

download_config() {
  print_info "下载config文件"
  rm "${LEDE_DIR}/.config"
  wget -O "${LEDE_DIR}/.config" "${RASPBERRY4B_CONFIG}"
  print_info "defconfig之前的config文件=========="
  cat "${LEDE_DIR}/.config"
  print_info "defconfig之前的config文件=========="

  print_info "根据缺省的配置文件生成.config"
  cd "${LEDE_DIR}"
  make defconfig
  print_info "defconfig之后的config文件==========="
  cat "${LEDE_DIR}/.config"
  print_info "defconfig之后的config文件==========="
}

pre_download_dependency() {
  print_info "提前下载依赖包"
  cd "${LEDE_DIR}"
  make download
  print_info "下载依赖包完成"

  print_info "列出下载目录的所有文件"
  ls -Slh "${LEDE_DIR}/dl"

  print_info "删除大小异常的依赖，通常是未下载成功的依赖包。删除大小小于2k的文件"
  find "${LEDE_DIR}/dl/" -type f -size -2k -exec rm {} +

  print_info "列出清除后下载目录所有文件，从大到小"
  ls -Slh "${LEDE_DIR}/dl"
}

package_download_dependency() {
  cd "${LEDE_DIR}"
  ls -al
  print_info "开始打包DL目录"
  tar -zcvf - "${LEDE_DIR}/dl" | split -b 1500m -a 1 - dl.tar.gz.
  print_info "结束打包DL目录"

  ls -al
  print_info "开始上传dl压缩包"

  "${ROOT_DIR}/github-release" release \
    --user cxjava \
    --repo dl \
    --tag $RELEASE_NAME \
    --name $RELEASE_NAME \
    --description "raspberry 4b dependency"

  print_info "开始上传dl压缩包 dl.tar.gz.a"
  "${ROOT_DIR}/github-release" upload \
    --user cxjava \
    --repo dl \
    --tag $RELEASE_NAME \
    --name dl.tar.gz.a \
    --file "${LEDE_DIR}/dl.tar.gz.a"

  print_info "开始上传dl压缩包 dl.tar.gz.b"
  "${ROOT_DIR}/github-release" upload \
    --user cxjava \
    --repo dl \
    --tag $RELEASE_NAME \
    --name dl.tar.gz.b \
    --file "${LEDE_DIR}/dl.tar.gz.b"

  print_info "删除dl压缩包"
  rm "${LEDE_DIR}/dl.tar.gz.a"
  rm "${LEDE_DIR}/dl.tar.gz.b"
}

start_make() {
  cd "${LEDE_DIR}"
  rm -rf "${LEDE_DIR}/tmp"
  print_info "开始编译！！！"
  make -j1
  #  make -j1 V=s
  print_info "编译成功！！！"
}

package_all_lede() {
  cd "${ROOT_DIR}"
  pwd
  ls -al
  print_info "开始打包LEDE目录"
  tar -zcf - lede | split -b 1500m -a 1 - lede.tar.gz.
  # cat lede.tar.gz.* | tar xzvf -
  print_info "成功打包LEDE目录"
  ls -al
}

upload_all_lede() {
  print_info "开始上传release: $RELEASE_NAME"

  "${ROOT_DIR}/github-release" release \
    --user cxjava \
    --repo j2ee \
    --tag $RELEASE_NAME \
    --name $RELEASE_NAME \
    --description "raspberry 4b builder"

  print_info "开始上传lede.tar.gz.a"
  "${ROOT_DIR}/github-release" upload \
    --user cxjava \
    --repo j2ee \
    --tag $RELEASE_NAME \
    --name lede.tar.gz.a \
    --file "${ROOT_DIR}/lede.tar.gz.a"

  print_info "开始上传lede.tar.gz.b"
  "${ROOT_DIR}/github-release" upload \
    --user cxjava \
    --repo j2ee \
    --tag $RELEASE_NAME \
    --name lede.tar.gz.b \
    --file "${ROOT_DIR}/lede.tar.gz.b"

  print_info "开始上传lede.tar.gz.c"
  "${ROOT_DIR}/github-release" upload \
    --user cxjava \
    --repo j2ee \
    --tag $RELEASE_NAME \
    --name lede.tar.gz.c \
    --file "${ROOT_DIR}/lede.tar.gz.c"

  print_info "开始上传lede.tar.gz.d"

  "${ROOT_DIR}/github-release" upload \
    --user cxjava \
    --repo j2ee \
    --tag $RELEASE_NAME \
    --name lede.tar.gz.d \
    --file "${ROOT_DIR}/lede.tar.gz.d"

  print_info "上传lede.tar.gz成功!"
}

show_build_out() {
  ls -Slh "${LEDE_DIR}/bin/targets/brcm2708/bcm2711"
}

fix_build() {
  # 这个补丁会应用失败，导致build失败
  mv "${LEDE_DIR}/target/linux/brcm2708/patches-4.19/950-0131-firmware-raspberrypi-Notify-firmware-of-a-reboot.patch" "${ROOT_DIR}"
}

download_base() {
  print_info "开始下载以前编译的包"
  cd "${ROOT_DIR}"
  wget $(curl -s https://api.github.com/repos/cxjava/j2ee/releases | grep browser_download_url | grep 'lede[.]tar[.]gz[.]a' | head -n 1 | cut -d '"' -f 4)
  wget $(curl -s https://api.github.com/repos/cxjava/j2ee/releases | grep browser_download_url | grep 'lede[.]tar[.]gz[.]b' | head -n 1 | cut -d '"' -f 4)
  wget $(curl -s https://api.github.com/repos/cxjava/j2ee/releases | grep browser_download_url | grep 'lede[.]tar[.]gz[.]c' | head -n 1 | cut -d '"' -f 4)
  print_info "下载成功！"
  ls -Slh "${LEDE_DIR}"

  chown -R admin:admin /home/admin
  print_info "解压base包"

  cat lede.tar.gz.* | tar xzf -
  print_info "成功解压base包"

  ls -Slh "${LEDE_DIR}"
  chown -R admin:admin /home/admin
  ls -Slh "${LEDE_DIR}"
}

build_base() {
  install_github_release
  git_clone_lede
  download_config
  pre_download_dependency
  package_download_dependency
  fix_build
  start_make
  show_build_out
  package_all_lede
  upload_all_lede
}

build_from_base() {
  install_github_release
  download_base
  download_config
  fix_build
  start_make
  show_build_out
}

#build_base
build_from_base
