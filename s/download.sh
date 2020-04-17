#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Dave_and_Ava_Halloween_Songs"
#RCLONE_DESTINATION="/Blippi"
RCLONE_DESTINATION="/Blippi_Toys"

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
for i in  "-GtQN-a5IUk" "-VA-DKxxio0" "-yzEdyyWKvg" "-zOquCk0adg" "0Qww3JWkdGg" "1InSbLNhQAs" "4lcLvrYEbT8" "_Mhem1xH2aA" "bcshwUhRt_E" "BI_0ROCsmCc" "cEH1RpPh_l8" "CQQImhSVx1o" "ctK6mNyVpHQ" "D5IGPerEQx" "Da9EG6F38Qs" "DuV6uJbD8Is" "e_oMxWVcbk0" "EjLv0Fbfn_M" "G-Pq1XLNTlY" "GDQovUTdvyc" "GkRt9woaGV8" "GMKsxTqQu5o" "hAP0e7XpG98" "I3cNsu92nHE" "i7E1hL403Jo" "ihIVEO9maWI" "J4ST8F3_3kU" "K8Pax3y2YnM" "LH3h9bNWQ6E" "mwElEhIF8NY" "O5t7yq7wmyE" "oMNoCylTnlA" "oO4Ju1Xi6x0" "OQ7Ht6NV2ZM" "oS7zHMS-o1A" "oTLZ4Essy8o" "pFaxYleUATc" "pMbg_SxC6uY" "qbVo6EGpVH8" "rfG7dGlD9Pc" "rvirXBov-4M" "TSH8ChxUZM8" "TX-jjzzTkhk" "uKF0OxIGWTs" "uXaifgOV_8U" "v6jvc3ukqL0" "vH_gHahUIMA" "Vyu23gNly5E" "WzQaiGs8Bs4" "x72mFO4QCtw" "YqoeuV29Occ"; do
  funWithParam $i
done

rm -rf rclone.conf
