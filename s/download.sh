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
for i in "0DiKJZ4krO8" "q7ntpU-egbE" "u1sYaKlFrWc" "MutkoAXJcnU" "gpn367VW75o" "EL7LNGzL0cc" "TVDVDfP79tg" "myRZ_pNB3B0" "Rq-coOBsOgU" "uhHmR7zlGbg" "6SZwShdOGlU" "CjbC9wAErts" "5tCu81Ivpc4" "lT2C3nk5EkI" "unFi4BnFda0" "-VA-DKxxio0" "fhzRq7knmcg" "2arNc0AaaM4" "r7rBvIAMljs" "H7FUoV7R_w4" "9Y3e_agATB4" "cG4WXPO5agg" "BkANTp128rc" "mu6RrR4mIMQ" "0ElfdZfW8xc" "oIYr10Nntbw" "UksLudzbUdU" "__Se7eA1SE8" "zxA49vlyop0" "e7M2Vo0GrAw" "MGW7V88HxOY" "eU4qSPbVtu4" "yscr5dcwbic" "d450fEnnb-s" "KuLy3mePMnk" "rZgkDxbEXZs" "-yzEdyyWKvg" "hCKm7y-npcM" "sHRWUTHUELA" "HDpna0IiHmA" "xW14hQrjDdY" "YQCZRQQ19E0" "WMo6SrDmaGY" "6pqCWWJs6CU" "h9kgnG7EiG0" "98AP1-eJX3Y" "3DBfEqTkvCE" "qzfXqBi21-A" "q1fjTVPz0h4" "DtFDan6_LFU" "xc2HkBH3PtM" "Jwu0yNc0tXg" "YhXF2QXNbWk" "FXqZ_W71Mbw" "_D2gsEY8f6w" "lvYdi432OjQ" "vHQjvrFUdrE" "fKy43DZ8NU8" "Wh4Jt92riGI" "5MMMOH29OzQ" "rAPg4QdnwCI" "o7WRp-6lNAk" "hMS02SgR6Is" "odTEVFBWJ68" "LtZ9pB6cWuk" "llQnOrvPo2k" "Go9nXFVbFDM" "J_pKNAldA8I" "7b4CJsTRmMg" "hNAC-fVAyGM" "-GtQN-a5IUk" "Z8oWnCi_Vaw" "kUgecAkXOB0" "MxohtnbJDwM" "AlupMaSfvWQ" "kH8pBirqWF4" "vH_gHahUIMA" "TX-jjzzTkhk" "GkRt9woaGV8" "pMbg_SxC6uY" "J4ST8F3_3kU" "ihIVEO9maWI" "oO4Ju1Xi6x0" "_Mhem1xH2aA" "mwElEhIF8NY" "-zOquCk0adg" "GDQovUTdvyc" "EjLv0Fbfn_M" "G-Pq1XLNTlY" "hAP0e7XpG98" "uXaifgOV_8U" "O5t7yq7wmyE" "i7E1hL403Jo" "WzQaiGs8Bs4" "oS7zHMS-o1A" "v6jvc3ukqL0" "BI_0ROCsmCc" "TSH8ChxUZM8" "OQ7Ht6NV2ZM" "4lcLvrYEbT8" "CQQImhSVx1o" "rfG7dGlD9Pc" "qbVo6EGpVH8" "oTLZ4Essy8o" "oMNoCylTnlA" "ctK6mNyVpHQ" "1InSbLNhQAs" "YqoeuV29Occ" "DuV6uJbD8Is" "Vyu23gNly5E" "uKF0OxIGWTs" "pFaxYleUATc" "rvirXBov-4M" "cEH1RpPh_l8" "GMKsxTqQu5o" "Da9EG6F38Qs" "e_oMxWVcbk0" "K8Pax3y2YnM" "LH3h9bNWQ6E" "I3cNsu92nHE" "0Qww3JWkdGg" "x72mFO4QCtw" "bcshwUhRt_E" "D5IGPerEQxo"; do
  funWithParam $i
done

rm -rf rclone.conf
