#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/Super_Simple_Songs_Kids_Songs_1"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/Art_for_Kids_Hub"

checkBaidu(){
  if [ ! -f /root/BaiduPCS-Go ]; then
    curl -sSL $(curl -sSL https://api.github.com/repos/cxjava/BaiduPCS-Go/releases | grep browser_download_url | grep 'linux_amd64' | head -n 1 | cut -d '"' -f 4) | zcat > /root/BaiduPCS-Go
    chmod +x /root/BaiduPCS-Go
  else
    echo "/root/BaiduPCS-Go already installed!!"
  fi
  echo "baidu pan config detected"
  echo "$PCS_CONFIG" > /root/pcs_config.json
}

checkTS(){
  if [ ! -f /root/1920_1080.ts ]; then
     curl -sSLv https://github.com/cxjava/j2ee/releases/download/v0.0.2/1920_1080.ts -o /root/1920_1080.ts
  fi
  if [ ! -f /root/1280_720.ts ]; then
     curl -sSLv https://github.com/cxjava/j2ee/releases/download/v0.0.2/1280_720.ts -o /root/1280_720.ts
  fi
}

checkTS

ff() {
	video="$1"
	dir=$(pwd -P)

	width=$(ffprobe -i "$video" -show_streams -v quiet | sed -n 's/width=//p' | head -n 1)
	height=$(ffprobe -i "$video" -show_streams -v quiet | sed -n 's/height=//p'| head -n 1)
	echo "分辨率是：${width}*${height}"

	if [ -f "/root/${width}_${height}.ts" ]; then
		echo "开始增加最后3秒水印 ${video} "
		ffmpeg -i "$video" -vcodec copy -acodec copy -vbsf h264_mp4toannexb "${video}.ts"
		rm "${video}"
		ffmpeg -i "concat:${video}.ts|/root/${width}_${height}.ts" -acodec copy -vcodec copy -absf aac_adtstoasc -movflags faststart -f mp4 -y "${video}"
		rm "${video}.ts"
	fi
}

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s')

  echo $filename

  echo "start download $filename"

  youtube-dl ${videoUrl} -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v
  echo "finish download $filename"

  ls -al
  ff $filename
  ls -al

  echo "start Rclone"
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
  rclone -v --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION"
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}"
  ls -al
  echo "finish download $filename"

}

#checkBaidu

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

#for i in "ce5fC5wjmnE" "EgiQ6GliTrI" "Nktg1Wjs4l4" "z5muVY5jwd0" "7pMEQsk3c5Y" "vxq5TRCIOWA" "aKac-OOn3Kk" "yqlbn_nI2w8" "On7awTERpuI" "BF06WTCghf0" "9HUVt9KBVek" "RE29EUeJAb0" "GHj-C7TfgkE" "wq2g1QvVh7E" "zdTzGWSzyqE" "oC5bq9yJ2kA" "SC6pnWEvVIg" "sYwRV7WHzm8" "3h50Bnmgsbc" "4YBGRGBj7_w" "VAOOT5ZfQyU" "4qfz6l42Pzk" "chxQb4YRC2U" "i14agob4uYU" "zk5HGN8JXXk" "ufbOHl1mmYk" "i8tgIVkvQ48" "5CI29h-AXDM" "Vq151ZdLJCg" "MywYIqV9-W4" "kEXtSYPP_9c" "CTD6jBlIEA4" "S0o3alfcA24" "dNBC8jQFgHo" "mmjbF3A30eQ" "yFrMF0ScN3Q" "32ysrBC6B6k" "7h5Fm4NSuag" "lsuqa9U3wik" "RI6UT82cB_E" "KCLjdL8g-8s" "xbSSm_p782c" "uWegqqriRw0" "dcWV933H8sU" "Cx7e729w4YE" "_RQFMyof650" "UxyN-HgosQ8" "SpzLA-w1I8s" "83a7wLOTsXk" "494e4txpwSg" "L4ajCZ8_FNg" "BdrZWu2dZ4c" "3ahpruY9eYM" "1vpvFx0-uyI" "RuqvGiZi0qg" "0ARbIcYtSIg" "yWirdnSDsV4" "9IGUFTm_FaY" "6916kVhbEZw" "M6LoRZsHMSs" "0z5G7OXG6MY" "CDaUEhKQ02s" "UVTwCAA51Xw" "zwZeJiFeSSQ" "hXxHonmYz6c" "5qlbpMB-z_c" "eClGqjHz790" "ZYgUuTbQHR4" "UKNiCMrd3nU" "u0aAMvvw_co" "S0pUkqCdSH4" "nTVVz_wdG0g" "QSzrgQ-pMZM" "v-BvRlsbUiU" "dahOHUAzTFg" "YCf-PGu55Nc" "XXRiX8W83CA" "Ql3mSTzEqHU" "tuguGv649Do" "bWUgZm_AE64" "lCPJhybHBkA" "VK8t4-yzGog" "BIgQ0UQIkqo" "mQSoYgaIK1M" "1h6F-YngTi0" "V5Bs9xydba0" "aMTIm-D1l54" "xoyEDrMDirA" "S4ZAg3CxJiQ" "TlRHqE6VodQ" "NZUpZF1pQOg" "v1YjJmMvnOw" "hGakU7jeWGA" "MdYsH1GgQRQ" "449gEG7d00c" "iZ0brwNPj1g" "Cmd5Gs5FKuc" "a-npmDGK1Dc" "D7MhgeV9yA8" "zxIpA5nF_LY" "Pcwb_km9aaM" "b2yEUHSe9g0" "CfuGGkis_u8" "Vu0-98fgnRo" "l1O41VdI4zA" "9x4zQ9T2Zhw" "EHaoEKcuX0g" "V8iNAq4b7po" "DzA1VQL1oME" "u0umMnrsq7Y" "WENFvk0xixo" "UK6UNRnbfnw" "jWUx3s_kxv0" "oChB3DBcwcY" "Tm__D2tDJLk" "1fb98Jvjt-A" "_6HzoUcx3eo" "_3x0T3sHqPU" "o6BsA84i-fQ" "re3gXNTtwig" "dXoxuEkoZTs" "6MjaAbjOksQ" "BpkY2FKll_w" "CgYj3sNDi1w" "zMdq9jSaNLg" "lf5lYxE0c5c" "ykTR0uFGwE0" "9RXB6NvkxUo" "1GDFa-nEzlg" "nPJdrJTrxC8" "g64qCr3Y_QU" "1n9Hdk-UvRM" "E-krsNziXEw" "7jS9ObvOrZQ" "hW2DDGX7Tcc" "q0FhN13Pijw" "atTgTz6UKa4" "n8PyUO2PL4A" "dg0cQtVisLw" "-TVn7feLIQ0" "nxdKntlx21o" "8y7lWTd-DGQ" "grhi8MLM1i8" "B1zlTJaLX28" "-M7enVGkpKc" "3ABERaj8hmw" "xrMtjX10-LI" "70WLvlyPkv0" "QYyhDvuq8_Y" "s2rgaLmyiFU" "V_lgJgBbqWE" "fe5Jk7YT_JE" "gm_jm0DcNQk" "wmy1KpoM-R8" "pDuaaEq7rk4" "frDB0McZYmc" "aIspyUjAzYk" "0n_J2z-ILXo" "dIom7O1Uowg" "jdg50KzCR9w" "BFf0kyHoCg4" "bYkN5Qk_C8U" "edWvujH-SjQ" "i_JQwhPKzdI" "JTo1A4Xl7ds" "xqHpvx4UYQA" "WL5iQP3MN-Q" "wOVgRdravlo" "B0LscFd2vRk" "YP_T2Kb3xCk" "VNzRAjbs204" "Pm-wT01kDT4" "kJsQpFX5uM4" "RlG-QEwnLD8" "lm74Gv3tA78" "if5vr5s3lNw" "klDHM_sxYxs" "kDdg2M1_EuE" "nddRGDEKxA0" "X2QZwuK3LLc" "YpQavIAl-FA" "hts1LHcHCvA" "opiZNHQkYKQ" "nrv495corBc" "cm-6n4ChZ78" "EFj0K38sPmA" "-bhY6dL7pJ8" "n4rRWP-zB7g" "nFxAiWkSePk" "cAMbqRWqLXQ" "VvJJeqVo3vk" "lvI12tC7zro" "zOFjJXKqrC4" "VNRNAloCb5Y" "l8DAi3g_JeM" "2S__fbCGwOM" "DX2Er--LYmQ" "vD98OvvDNEs" "PGWuZl32s6A" "t_jBYEPvqS4" "fXFg5QsTcLQ" "OacrlJurTNg" "wCio_xVlgQ0" "XM7Jnetdf0I" "4-iPFeT9cOI" "YP5DDw-HX7E" "K26y_Ca9hoc" "9wL26G00pQc" "cFwWLLbHC1g" "A8hjmsBKM5w" "DuwTW6DzObs" "gVVfJb3IZO8" "lVFj91Z1AfM" "9XQSFLMpn_c" "ZMbtivZAbwI" "MxJ4V72amMM" "LormeVxHyQ4" "TjmGTbNLj6Q" "ooHTRqt9JeI" "0iTYYPRIS74" "3ZeB2sYs0Kw" "r5WLXZspD1M" "cH98E6Rji98" "q66PesWESnQ" "bLxgyqnTS6o" "hlzvrEfyL2Y" "osmEqRiEMvE" "EqEfTWx9n3c" "GR2o6k8aPlI" "IVkMX9bZtgM" "KbrSWbuWtmc" "Wc6twNQvTyw" "bt7-Hcy8JPs" "8ljHzljQrY8" "I_qUVEUZyTU" "XaJSlYMFHyQ" "OwWuH9Yl2Qk" "EE2ty34c7tI" "wAOWXcPsFeo" "jnfsPan6Qo4" "TtX8yVEF0-w" "vbU34sHDBbg" "LrAtBtQnvCE" "N_hjFaITRB8" "Sa_zH0RXfvk" "xNw1SSz18Gg" "Pbl4BNkAq_U" "pZw9veQ76fo" "8Qa6bYEmsvI" "fF3L482k9xU" "gjfxJm7cFGs" "KdHViSpdGTk" "dxVpuKk-BjE" "Zk5w8RY4AoI" "saDkICxEdgY" "tgUDYOlgx1M" "CCClRXsYiik" "W9LDW2LHz4A" "MNazl6O1Yjg" "a14yVguFFzE" "QDmmFnh5Zcc" "xPytnV4ljPc" "iEG5-W1NbfI" "-rrbzSNcSLE" "cR-Qr1V8e_w" "lBx9weADSAs" "bqhInQRrc08" "0oJG858Wrog" "bhyl7sPrTNM" "GS_cGsAnQvQ" "T1oz_d0-HtE" "IsHWcr4oNB0" "VaARSaHa5GA" "JOQD--a225k" "yr74toetdjA" "Tt_S9qoupAk" "oi12K9uAd98" "tP4_XQQ8UVg" "4XLQpRI_wOQ" "g3ZVCI92V_Q" "lryk31wxqlQ" "sfFwo7iQsDw" "hXrP3QEv54k" "eJpEAPk_-xI" "yNnfd0wMEso" "cjyRJc5lZb0" "e5BwVmidYwQ" "qZIQ5njx0LA" "It-Eo_Kq6rE" "F7t8ElO97yk" "6fz-FsHYMJ8" "iqYc5DZkdrk" "Bd1yjm_zopI" "i90w52ZtioQ" "eiE7MLBe4es" "loINl3Ln6Ck" "XWoxsRGkAwo" "e6Vz_x-y-IA" "ekUgiRynL2Q" "13mftBvRmvM" "CTz-L9nUZhc" "fPMjnlTEZwU" "eMhGm5LrBDs" "JQPMAumkudY" "tfteCPMkKJE" "kz_EQSfFx0g" "dUXvkLajeo8" "4pfuapihZhI" "OheHnFixwVk" "TbKI-jjpPx8" "2lmVPBeVoWU" "aAaCq2t5fUg" "peO2zgnEwJ4" "Mfb--R1fhtQ" "_6crTXWqNwg" "EULQrI3aVik" "UQfvAlmr5g0" "nsumE3hdj1I" "CSqVcTcQ_pc" "9w0wJrwNyxg" "mj6l_5vDEAY" "Nu3R6d54KNo" "G5AziK_oF8A" "9epNpaGtLic" "3PcmHSPVlKY" "sJq7tFYmQyc" "VJXg2xmdG7k" "-c-pm_6kvyU" "KzPNNAogq3w" "IbkSoGMpZVg" "PraN5ZoSjiY" "XgTNWZMpzFo" "SFE0mMWbA-Y" "Hf6oXuf7VbA" "ihBUjRip3KY" "FMj4fyy9xrc" "PDnXXgK-OXI" "aZHxiShEUtg" "qeSSmNRBlgY" "trDl36m9pgA" "uXz8RnTn5Xw" "5Y-ZvM_2Sjo" "iOHZHMCPWvE" "kt319a0GkCc" "l-sEZaHet8c" "ALcL3MuU4xQ" "A2TLW0WBLow" "JRMAptlBgTk" "D3Vpnkwjblc" "JV-D_K4drsA" "8tJdU5bfY7Y" "OBSx0laWFZk" "GOCroTBFlFw" "TqfMHH67KJA" "fN1Cyr0ZK9M" "OzKY5YHnOTg" "HVYXHMY7wvo" "uDjOeb7xEy4" "N-6bxyzyHZs" "WX8HmogNyCY"; do
for i in "ce5fC5wjmnE" "EgiQ6GliTrI" "Nktg1Wjs4l4" "z5muVY5jwd0" "7pMEQsk3c5Y" "vxq5TRCIOWA" "aKac-OOn3Kk" ; do
  funWithParam $i
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
