#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/Dave_and_Ava"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"

funWithParam() {

  videoUrl="$1"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f 'best[height<=720]' --get-filename)

  echo $filename

  watermark_name="${filename}_watermark.mp4"

  echo "start download $filename"

  youtube-dl ${videoUrl} -f 'best[height<=720]' -v
  echo "finish download $filename"

  n1=$(((RANDOM % 30) + 40))
  n2=$(((RANDOM % 40) + 50))
  n3=$(((RANDOM % 5) + 4))

  echo "time1 $n1"
  echo "time2 $n2"
#  echo "[0:v][1:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='lt(mod(t\,${n1})\,${n3})',drawtext=fontfile=${fontFile}:textfile=${textFile}:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.5:enable='lt(mod(t\,${n2})\,${n3})'"
  echo "time3 $n3"

#  ffmpeg -i "${filename}" -i "${watermark}" -filter_complex "[0:v][1:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='lt(mod(t\,${n1})\,${n3})',drawtext=fontfile=${fontFile}:textfile=${textFile}:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.5:enable='lt(mod(t\,${n2})\,${n3})'" "${watermark_name}" </dev/null

  echo "start Rclone"
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
  rclone -v --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION"
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}"

  echo "start delete $watermark_name"
  rm -rf "${watermark_name}"
  echo "finish download $filename"

}


echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf


# Blippi all 160
#for i in "PKBtmAU0caI" "fdQ72fTORg8" "sRmByDMcMF4" "Qavd3I3kMak" "ClQShkPou0M" "JfETdDhaIF8" "abKZYpyEjD8" "X6k7sGUzprI" "bvVPBd3ZoxY" "Pk3Sj9bnFrY" "eGaNvkZCVQE" "8qRoI9XAYSc" "TLBR6PRi5Bc" "ZzoXzVbSFXE"; do
for i in "5OflynNaZxM" "S8W9BJ8VIfE" "421miR6a98I" "xYX1qKJUuj0" "PPg9lNREQTg" "WiIgmLeN4bs" "zT2HDu8c5l4" "waacy53T5RU" "SdRbkizKKNc" "l-cGyFIIFUw" "uF84we84Umg" "dYDr1m1gGZk" "bOUiKUryG7I" "UOJnT6z4nCU" "AFSUq-fbiSA" "4G2mqt6pEcE" "cKsieA9yqWo" "4N-m_D2Zax0" "VyPDo5dieZU" "je-4KXWgPOA" "mHF2My1MDzs" "FuHwEsXYICU" "JFUGJzTlJSk" "e1y6eWcNIlU" "UBIt27GPQSM" "9SC_nNdup5U" "YhXd7y_jA70" "JLflMyaJA74" "7TI6G2VmUII" "WQxWtgFyVt0" "1gzkRtrdHi8" "_JvpW8RwMcs" "DiMkVQsD_AY" "daGcfmBclmU" "6aGDzc_Mj5s" "kNPsqzzoekw" "ditP1U_VoNY" "BFzusKjcvU0" "YOoNp9KMtvo" "RsspYwyHjA4" "MRZOetNAhUw" "MKbIrzz4eh4" "P5h9NFEkc-Y" "wtkIIOq6BR4" "DbT4mT2O5gQ" "v8hSj0cJ_lg" "b9y55WKOD5Q" "aK-UTjNA3Gc" "R6tREBLCAp8" "Qavd3I3kMak" "dv3tzVR3QHU" "TLBR6PRi5Bc" "foTbS4LEy6U" "zobCTA-wrBQ" "SqDDUvrX34c" "qQ6xVTyZlSc" "-H64CLAki-U" "wHEYFZ_N2WY" "mi76YYcd8k8" "MjTB-oNr_yM" "L3FVCkAYKeM" "aSbs3edLFRk" "IGyBDouIjTs" "TcJiyOA9hFc" "LGerEVfvlvI" "gN06dMqQHUA" "RZF2JeOuOfg" "Rjtj5JsdJu8" "NiY-xCfvsjg" "c3ObeURhKP4" "kD0BuE6hNbo" "TsjoqpwQDlA" "JysZAbzYT9I" "MFmBFJWL95o" "FZd62pr9f58" "dOcNHtyC8Uc" "vFor5dwMN-k" "WiHQInj9_zg" "nDz6UxlkpoA" "Z-XKX2V6z-I" "yBk60XrsUGU" "NKqFae5e4Dc" "Ac-U_5K0c0w" "T-ufbnea8fU" "5ICKKMRFj8A" "isidNk0Ppkw" "zv5x2x9xN5I" "gAMDmh3xmog" "kvOTKoEildY" "UFA7pu-mGkI" "TOUK37GXEW0" "x17Op8V46zM" "1O-slHthyWM" "nXbU-erJTZU" "9dQBRxQVK0M" "c-9XvIamKdM" "OcOdpL1k2jA" "_PjDzY_p_2s" "2jK8x2xIJE4" "eeKaCSzldOs" "0ony-BsHqW8" "7f7Hn_WiD5c" "LhrDEROGThg" "R40YBMOCxqg" "J4HbdrUl-m4" "ZXbB_IM2d68" "8VDarxIMOcs" "_Brwu5rdiAM" "Cr2s_J2DWkI" "yAL1S02zsVs" "eGaNvkZCVQE" "ClQShkPou0M" "ltqFIWWQ8Lg" "bvVPBd3ZoxY" "z7GH2jsYOTI" "X6k7sGUzprI" "6y_2IYBGsdk" "ZzoXzVbSFXE" "nXdn4xJlFNo" "JfETdDhaIF8"; do
  funWithParam $i
done

rm -rf rclone.conf
