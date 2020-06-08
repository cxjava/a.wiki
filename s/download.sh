#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/Pinkfong"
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

#  ff "$filename"

  echo "start Rclone"
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
  rclone -v --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION"
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}"
  echo "finish download $filename"

}

#checkBaidu

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

for i in "FLb5zVe1M2M" "FKeu7FHmPkc" "GH_9LppLb60" "mni6S0t5A20" "lpmKWPQuSRU" "ewHLIIJFJ0Y" "4AUU-wcxqxU" "Zi9zXnFKFOA" "M3P2GwUfkrk" "h1etBPcbzAc" "TdhuRVrqPfQ" "SU1PxeIVLDE" "ElWQ-wSwmyM" "DRM8dF-I17M" "K5EWUs6FCDs" "bFSHv37mD40" "gQnd1T9R8nA" "Mh7BpqW0b7M" "Jpda18_fdNs" "YTTdEtCrILE" "nQLWJQqBm44" "IkTtwfz30HA" "7gWMY-zBp08" "HvqZhMQYNUk" "ws4M5j_rHnU" "3xKIbjc3y6Q" "9gc-M1-8m-M" "9kG7gwadFTg" "g5C5Idweohw" "lBnYSD7-MY0" "CN72EBnf1Lo" "2qiePdbL-tw" "mhG8NXtHjpE" "aWE4B23ULlU" "Vw9OeHP3e9Y" "8wrKSBWJ-Fk" "h0JZMjqZvAE" "IE3FgnBv-6o" "AKyXUKTGQ3E" "QisXEfE9fB4" "IF6sz8_Pn-U" "N_jDmVykIxI" "HpomFkiSXD0" "5BPtR-9mLy0" "_bcydluJ_mQ" "Tu_cxBJ-cS8" "3IGC-dNzdzk" "q4EotyFVdzs" "MEWwQ6DB2SY" "kiWnA30gLZk" "ENIGQQTv0SA" "psLLYHAY598" "a1IWWXZkHzY" "oc70cWWGvpU" "AULn1UTcEwI" "L89nN03pBzI" "yOyWjRr2uvs" "ATcQO527FF4" "L6VaeIVDCSI" "ipMRkbNMtvg" "J3vWhM18PpA" "5EnPKvUSUEs" "XxVnog80Sq4" "aeMayRh2fKo" "hNQImOGy2Iw" "EjqvL4V8jaU" "bINDFQdX4kw" "v2-vAyN1uGU" "JqecMHW84-8" "J4Jk0f04ums" "7L4puKyClsM" "3JwverAyP-g" "mUG5KHjR1VE" "7nNU8zSlmUg" "cG8Ij7YMbu0" "c78TYBzBDp0" "_1Tj6BwVDOI" "2V0x6FGk8kI" "FCCVCUH_u0s" "kTgPOX9qCiw" "len6J2icr74" "SB4_Sd4SMfI" "LpUzaHQlvno" "lERpuWUF9ZQ" "-nUgius2BrY" "QPKcMCHp6dE" "x96_3SkqyIo" "DmfOxBsPUl8" "6e2ibUq65tA" "uG8uI1WGkO8" "_Y0tNbdo90w" "YLvvsieVbwg" "1crR5QOsZng" "vDsLTVVjr84" "Xv9RphEP3yI" "oNCOFQs70rc" "LOGoXmC35Ks" "0_d6Urh3fFM" "jmViFyCAbzQ" "n3ZMF2lsVBc" "LALMimG1MDY" "FU2BH2YBgsc" "GrOaG8Gaqas" "9XetS4shqVA" "kGfB_uZfQO0" "MtatHjuVWKg" "iBhoFUd2fq8" "-QteQp3h9J8" "IwwMf7SEYys" "FJkSW_8hBF0" "v7j5vmRfsnU" "RahVKGAaP4w" "01ULEJ57Voo" "tv5TSyxy8nc" "38twGK1c1Ow" "W5GKJzm4nKM" "yLELW6d8K_o" "6up2opGLnXk" "wXjbiesElYc" "gm6aYh1Zvyk" "m2SoR7ahkG8" "kzqHmSgskmQ" "6wvYWTaBhcE" "LfGXfdSccl4" "lJbT6Cm-l74" "069keldmgdI" "InrAWVcED68" "OIl634Ea03g" "x4OxZiO5wcM" "FvAr_3INU3c" "AkYpUoM7iq4" "PNHpAMddYm0" "eqL5Dpt1fLU" "ZkmeqSLQYic" "fmLaL3BqtTc" "q08GQ0UoDsE" "-wwmBHSBhcE" "aIp9_iLmx48" "luQZKn-Mt48" "23vmZ-r2RaY" "iWw49wTBYMw" "Df8n6eeruqw" "5qiS4xkPdqk" "ODJhKmzYeVU" "9LwGED7CdaU" "lcFuMXJldB0" "AGz0xoV28_Q" "AWCWTYuTPWg" "3d9-Ux167Jc" "3nsCMkiKp5I" "IxYF-UC27mI" "aRA5DW7HqYI" "aDNdyTLw3zI" "oGXwQF30eIA" "u9q9BWxvtmk" "pa87Gt_WOYc" "vg53wDWgzjc" "OKsdsO9p0Bk" "pVqX4mp8mRY" "oufUlKsSLWk" "ZdxxcxwoTFc" "AqRqDJOETBc" "W2_-kyX2G2E" "VAzpKQmzOno" "TrIun9K9du4" "EOmzVM9P0oo" "5VU5bKgoCk0" "0eh3DiE9bNI" "su7habU5hQU" "gbaANFBEgjM" "-3q7czuRVcI" "_ZTEigGSqHs" "YIfzFlcdWZk" "jMajenf6ms8" "HGT9ziOsOV0" "JNlIrUcRxPM" "2z2f0WkvS4A" "Kx45tVIQsjs" "ndgwGEMHTpc" "oyivjddcT40" "ANqpsaE-w2I" "G8PZHm2mDmc" "2WRPdtBsLlM" "Z_Jd545nyII" "1wlok4pyFF4" "MnDDIzzJ5Qk" "Da7WH3BwGrU" "AmwrdBqaWq8" "ijrzHerx5iU" "gUJ3tJm2exA" "HQTLiYAJ24A" "gZhkDjJfRzU" "hHvT6S2JZkA" "ELTCaomO9ok" "mJuwvZORryI" "JMShhDDBNpU" "0AnuzqK0-v4" "BIw64nvuCJU" "5PrZBQKCDQw" "IY_159NxfXY" "LlR5-9oKahg" "gMF26jjM1OI" "PdqObvq2dWU" "Fq9OLr5dYl8" "tB6mqBEuL44" "y7pxpxpiOJQ" "giykN7kNmGQ" "V-aK8i83C1k" "UBAdzuifSqg" "cy9wh3BHfyA" "PNGJT4-drDg" "pLIR1FS5hhA" "Szhnlb2qDlk" "G5ZTwyqhuHU" "AMZzZS3a1nQ" "5O3_gcJSh9k" "fZgrAGSFvdg" "PlJxdBw2s-w" "xfH2PT8SkCo" "_g6_44U2168" "zCZEq2ithO4" "yRzDzR_0JiU" "4QhKBvYtF-Q" "KskggvYiG1I" "_emkPUpZsL4" "XMf0vSFDa3I" "zgX3UTLtIVA" "g2kKK-Nb8fo" "IyAfBxHnos0" "-fJ_Lvy_LAc" "oiKhjsqHR9s" "7hRU_dQSZpo" "UWGASQAaTWc" "LkoOmps6HaA" "dV95z1pI9Pk" "eqm-sp1u7jI" "Y1oHqcOJlKg" "qHHe-t9XOLU" "Hh5AQhh4ahM" "rlYHL_VpTBc" "_J6SysVkR9g" "QcXf_BUI8I8" "12gkljGd-ZI" "kIhLg8UX6Os" "1cusPmWJqjY" "WFAJNXnjf7U" "3ISO_2aUqWQ" "fE1IJjXITJU" "q3jPRfVFWZM" "HPOzOHzsUnU" "sUTrktLJ23g" "gAMmzYMHWIs" "P3NrXpSGhxs" "A03AgTtuWh4" "Bfzne7gYX5U" "LOFiQ6FkhMA" "cfPKrnatyFE" "frxhDwVezyI" "nsWEboCBlxM" "qVWJLEj3qTs" "qmvJ3LtEdiE" "ElpDIwLzoEs" "4d0WYPcQKyw" "oBXlrGNpuig" "W9bDtL-uce4" "Iliz65zm9kY" "YBmxMb7u50k" "b-_GEZ0O81o" "2ArkNDVFZOM" "HVDY3GxjivY" "xieEbrmIQD8" "gTXdCBjI5nM" "PY2Ua24DAeU" "jniptfCE85c" "JQCNfeOGpU8" "OJ8j0fWKSwo" "YGi3f_fHIzg" "DxFgfuOd0i0" "JeNDiSib-dM" "mWFbtlsDFHc" "_iy9xk6nBrI" "72FIwBh32Fw" "5T8ozkbihFA" "lbVVtI-u374" "ZMTW5-un5vw" "TVwodnTrBOc" "Vv7dBU7QBbw" "kjvl9ypIXW8" "mKQ2i-C-6UE" "UDA7wWTCIDk" "DX6SXrSDErY" "75kMP32RVQs" "4UL7ob_K1W0" "oNySfVeyFPo" "Sn_6mwwmQkg" "igovq36XDZM" "P7-UNYm0P2w" "DUyklB3ZtOU" "Zwy4JuwovZY" "itdem0Xhqnk" "icVXFgLiz24" "DuE5rvbW928" "oRisgdKfBXs" "XQjYWYWi8bU" "lANiUQ5thu8" "G21shPPAjRw" "001uJOGDflM" "kzFIie7nBIw" "emQn36tlxkw" "xNhmCy5SLzI" "-_nY-zLuvw8" "gN3pn_alymA" "zOrco0XjTw0" "RNcVBZQTvTA" "6LETgakfHZI" "3dOhbmcV59k" "zOGAl5CrJw8" "QutKjnl9ET0" "41XM0iK-8hA" "VWNMKX8Cp_8" "3z-wfHpZTbo" "Wp61aNnhLNo" "RrBwM1jjZJU" "y7hF4RK-y4A" "hlpdtpCpmZs" "t4RxmSFs5Og" "YFz3cdbt_68" "1m3KvZU981U" "-SxVRwAeVTk" "Yohg8QpMktU" "lgaCXQGwJ9A" "suXyfutxyPw" "Xj7UHA52Fhw" "G0higWvLBjk" "Syx3oma-od4" "0uLbfGc52Uk" "dErNwpR-lX4" "7iTE6trMuX0" "Km2CT9XYgpE" "F5VgRv9VfpY" "QU3IjEZ-cwQ" "jc5xMq6716M" "Xhqwca35it8" "F5tM8gklnyQ" "hSm1yTMqMtw" "aQq1_DLYTxw" "THE7VkqY8nw" "_VtQ5r3I5Ok" "eJjuWRQkIqs" "UULyo6CCkQc" "5ThwxDOzeBc" "LZDdxQO3HRU" "awhahARDpKE" "TZNR79GkFlU" "twiz3l8NMkY" "HYX6H0zRmbc" "ZOrgGofl4rM" "SRJevyOxZwo" "-SGU7pXBGzI" "hf1HTLrnrP0" "k7dxW_kfcSI" "V9FOjw5v3oY" "RQwXNa-WBsM" "Ipq9GPLpg8U" "RIsyHeqpC1M" "RWHNL4t1Qxs" "YAW-A_BvKvc" "bfvxK_EtUFg" "QDe2FYO-Zsk" "qNhD5kuyH1U" "7Dv9PAhzFmk" "3tZBqUi6V8o" "7zn2cIZeJIo" "aDk-Ru7FIAg" "3FSM-Kvc88A" "nNkgc6M_KZ8" "Z4FUWbLj7ik" "JNaz4o0Rg0E" "-_f9w8wvrcg" "C2LHjpeKdeo" "xBOYDTVmmVc" "oH_BjBhHXa8" "40LZ_VG0pSE" "VkL0PQ3WYs0" "k65e4kc8XZk" "oftTnla-5lU" "4MwyyN0SVAA" "7bspxYDYfj4" "B4FaTs3ejY0" "JYnvpJL-0HA" "oOccLId-LJg" "A2ypq-RnbtA" "nNbZhIv0szM" "bRATYSlbEiA" "hyWI17GVO_s" "WZ8y_Z2lSOI" "oiFLnR_0tzM" "rQq7DX09LTw" "vQ1bkvnPq20" "R0pAzN7A4v4" "2jB_FyD6OkU" "gaJ11j8kAL8" "PTvWCACOPCE" "B9WV0sPnm1A" "Lj0B6HQ8jE8" "LRD4zJ5eB4c" "e5xlhLx1WMQ" "ncFf-Csfxrw" "wV3ip2KJ3Ig" "UCov5mWK178" "ULfCfncbu7M" "mmMzdSxo2Mg" "sNhTVc5YQeU" "EbyyrxGV2dg" "YZ11C-U7S8I" "-5aHfHtvwOc" "KJ7LYO6ha7c" "-wUTSAWOm-s" "ZdG9e0VVK-Q" "_5TEvQP0kCs" "Knn55uNMvXU" "2yfD-_AfoLg" "exOLaqNUx_4" "d4Fq-9dWW_s" "vwcAQtnFRA4" "0xiN3vges7k" "3371iwahiQs" "5zKSO_hlqIg" "Sux_Ut4nKGw" "rvguF5lQyVE" "_Ma-2OIiy1U" "hVDVhwuq2qI" "kYwSm4bAJKs" "PZrZAjCxLJQ" "M-B47w6bvkI" "3Cq9mXTAyuk" "928k7TTPpb0" "Hx-6qH8NHow" "AK0fjFzlotE" "nCsgeCLJQnA" "0B6Ge0FzHG0" "bPsPu1kTs6A" "JEILbbcGZgk" "gI6XlUdHeM4" "s2sDbEuDD7c" "XyUGtgfvRjI" "-17HXRQXrv8" "0fdSAtsEdPA" "Z_m4DAfn42Y" "eYN3UM1dFQs" "-4Ju5ePv4xg" "7QqOFjFOI4o" "DQV1Frphp0o" "zOPzkGMHQow" "N7RgfjwITkc" "Qo3AZ-RBrI8" "tsXgnjQV5JQ" "q6qmIBdxOEI" "PhrEtE8EdNg" "vGI44iy087Y" "nFxsEBJVIyI" "rSP7iqbrJT8" "A8eeh0-j05U" "ByISVUYeFr8" "nOALa8lLlvs" "yktM4URCmUk" "VrYhFd11o0g" "B994kU66eFk" "EI7B8t1i_Os" "JxTlGg0gnz0" "hNzLm0nGzUo" "ArdVxSUBrXo" "MFgA-0HjecI" "DOWY2NQT8K8" "KLV2SmKptx8" "UZAlw7P3WHU" "3HXKCrfsjAw" "Tb7GG25Y91Y" "EOpc3y1XsKw" "n8jnAVderjQ" "0mYGgbyFq98" "3_xF-8Ju9Aw" "U-DpUnwftvM" "BeWi2VjsYUE" "dVbCQ8tD2t4" "oJjPvXTCwlw" "l79FllW_9u8" "98jv8sEADvg" "v-QL6EyxIAs" "A3BckTsD-rc" "xwYyVQXMEQU" "FycfqEi7bms" "wooYZCJI7WI" "YS2SoHYU36w" "3EWCxBegV1E" "3JuZfKokyOw" "xz1WI7qIYiw" "3O5WVKPrZzM" "sOcgDU2Zfww" "pccXvTx34Lk" "XaL1PfmgozE" "vcf5uhJg54w" "XfUrmkjV8Ak" "vsOphERqsZU" "c0p7D9v4dYw" "qS21Dk1j40w" "AoXpTQwB5qc" "JqIKtHztgTo" "Hlh_2kTuCIw" "6NrA6sZLHLE" "S-T2yUv9FV4" "HaN66hxdNc0" "Bik4xORsF58" "bhwhqlgOWQU" "qNJRGHk7sN8" "bi3nHgwxssc" "ffatBfqfxjk" "rGyMk4yvyC0" "nA3XS9U9w-E" "n9pmmGz-16Q" "LZFwXQKIaB4" "HpTpQC0JDtI" "O7ybra3LM48" "ab78p6NK5fA" "KlGKy8DKweo" "6guRu_myXno" "Le2pXbfT6n8" "7j9I98B7NUw" "3Tz3P3e5qXk" "J1d0zMOyvRE" "sLFdnqMrGCM" "FfuxTpxUWIs" "hAb6G2_x_2k" "GX9W_IcWxec" "oiz3kJVZI6E" "5h9hTiN0xRk" "G_J_v65UXh0" "8W2snKOWIuA" "mW1Qheqda74" "euXU3EPldvc" "QRdyXXwhIrA" "luEZmRS6FTo" "_7i5-yxWoGA" "eVtfjJWRYOU" "6UIBu-2Qy0Y" "_svII1K-iew" "C9pOWPHVv04" "r7y-_x3o000" "mdolTNroyhM" "GoU6rdacqEo" "G2-6HBoS9to" "Te2M7oYFQgA" "XDy2QD-4O5s" "8rEziUjC0ag" "Fv5IVx27mkQ" "MC7HiqiHppU" "EtXObwSbtDs" "o8-JuGIiDIc" "l-9xR5Epbhw" "GWgRQ-k8Dm4" "LTOvHnSXv4A" "mHv7NCyVsAU" "qZyJPZxsmZk" "U2HYR2JYgVo" "DNyhw0dG498" "fCrQzqFOp1c" "DHbO3cZhFbA" "hABfglUwojQ" "lSPqgorrQnY" "9FgQGdx5pD4" "93bkPR2wNz8" "tg5yEkEcqO8" "fwP0XmkBNDk" "b0BeQE-q3nI" "B30gxllZQZ0" "kvP4T6_Ji7A" "30Dm_1uHdwk" "x1j4VPudwJo" "SGaU10dnH3o" "bs2miUDQIvg" "A-J-m3-uN90" "e1C7tjc29g4" "7xyXB8_BetQ" "4DoO_Td6k8M" "Tg3U1uZunE8" "VXo4ncRKJ1g" "ZnbJur6uyHU" "YdG-tOtpyM0" "HdrpcFpWQdc" "nSuj1Z5pqfI" "jXOqbjQFk9M" "8VtfdJAuwe4" "Q5GegqI4IJI" "YOXwXXNzWm8" "9L9XYdJ5beQ" "i6rme13TCJM" "SGeT5ypXP4U" "Y632IiQRQ8I" "UXFGskW24tk" "uk79GZyxulw" "M4rjeo-BeTk" "5NFhsyfF-AQ" "XwduiqyxmpM" "JwUPkrlyzgI" "uqWdhLfR9do" "_P60GIMnlpQ" "hNCjI0SP-ig" "ck5KcbUzrw4" "Fr6dqgFYZ8s" "8R4m5JU2hbc" "O4a1AGmXFks" "jyAXZaJWzzE" "H2QHkWrLBZ0" "VIDcRSutPsE" "bF_3ZWhwPLI" "BxPzkum8SQg" "fU5DQrSbXls" "WApvQ8yp5WE" "5owVYQc0k7g" "yQaFE6mEQI0" "l-Jdu0sJJ-M" "1Q2tV7sY1Co" "TzBAyWb7pak" "5JXl1UoE4NI" "G2KGT9z6PWM" "GzPX7U3AkQk" "qCS0X-3Mihk" "pwcA_xjw8vs" "yFH-qig1EvE" "rbsEaqvUjmY" "2waoMNlmHro" "vd0S3Oin2Ds" "ePUlJDpTQws" "ueakIlXYODc" "qZS1upKuWy8" "Q3vH8TjBkTg" "wyUSvuHQlvM" "3JqYASYo1-M" "CiPJnB6_8VQ" "me8iJoWacrI" "Xvg8y9PdEzw" "DGktCj69ZAU" "VrWw0k9Rlcs" "heClHIIFNMg" "Wwc-l-cfB-E" "_Wpoc3RlakI" "A6dDDpuWfP4" "v2nQOUL6hWs" "Ux6at2RSQ0U" "E7Bf8btlYkI" "iQDAsRJRFW4" "6NXFwCGwmJA" "VvXfZFpY-WY" "t_vvWbbBDcE"; do
#for i in "ce5fC5wjmnE" "EgiQ6GliTrI" "Nktg1Wjs4l4" "z5muVY5jwd0" "7pMEQsk3c5Y" "vxq5TRCIOWA" "aKac-OOn3Kk" ; do
  funWithParam "$i"
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
