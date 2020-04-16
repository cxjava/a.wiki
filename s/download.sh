#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"

funWithParam() {

  videoUrl="$1"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f 'best[height<=1080]' --get-filename)

  echo $filename

  watermark_name="${filename}_watermark.mp4"

  echo "Rclone config detected"
  echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

  echo "start download $filename"

  youtube-dl ${videoUrl} -f 'best[height<=1080]' -v
  echo "finish download $filename"

  n1=$(((RANDOM % 30) + 40))
  n2=$(((RANDOM % 40) + 50))
  n3=$(((RANDOM % 5) + 4))

  echo "time1 $n1"
  echo "time2 $n2"
  echo "time3 $n3"

  ffmpeg -i "${filename}" -i "${watermark}" -filter_complex "[0:v][1:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='lt(mod(t\,${n1})\,${n3})',drawtext=fontfile=${fontFile}:textfile=${textFile}:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.5:enable='lt(mod(t\,${n2})\,${n3})'" "${watermark_name}"

  echo "start Rclone"
  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION" 2>&1
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}"

  echo "start delete $watermark_name"
  rm -rf "${watermark_name}"
  echo "finish download $filename"

}

for i in "aSbs3edLFRk" "NiY-xCfvsjg" "nDz6UxlkpoA" "T-ufbnea8fU" "JysZAbzYT9I" "kvOTKoEildY" "nXbU-erJTZU" "2jK8x2xIJE4" "7f7Hn_WiD5c" "R40YBMOCxqg" "ZXbB_IM2d68" "Cr2s_J2DWkI" "ltqFIWWQ8Lg" "z7GH2jsYOTI" "nXdn4xJlFNo" "hVSa9QVllXk" "z1MxdSDHbK8" "3yG8_HJLwhE" "kqI1CIrXynQ" "JkXDmcRJJcE" "L4uhn1HedTM" "XmgbEUTh6gc" "b087s44F7vY" "cTKunkEFZxk" "w0eJJUv9BEQ" "H-rTDaFhr2o" "wf6uzJ-XjvA" "n8DVwcnrSV0" "2ha1fXEg7MQ" "kYLRs7SsZv4" "e64bZ9c_kxw" "nft_kYth3B4" "6rWPGryk2xk" "5FGe-8f2fY0" "FosJIsuBN9E" "D58NrQXyTx4" "LccWovSJGRk" "wQKCbrooyck" "IGIGHr2pMj4" "aHN7mlZFvKc" "4tbNHErf8sQ" "HFypgjYXfCA" "UivjsjwDo8Y" "25WIA-7LZFg" "w64alSMBq6c" "aSXPTxafbPA" "ZYiPnxEsYEU" "v_DsIPqyFW4" "TlzXEwIB_co" "o_b3HciciLM" "pxOlne-ZWbI" "V3K0L-J1Koo" "kPiGsrwdxuQ" "g9xubmm3tgU" "GvrqKKLeN2Q" "5-CqFOBn_VY" "Ros6UL4dz_A" "dkJ9Htuzc68" "USJs5tbGXHU" "zS3OX7UUQQY" "swAubWEvjLk" "YjJNyFPJLjs" "ZGDY_39VWM4" "7yRzAFKviyk" "ZzlbkNsJvO8" "nDepQMIMh1w" "PSAkZJPMlao" "-kZNcYmDp6g" "PJYZTVhMNfo" "rqsvToXY3WU" "JbZJFx4Ll08" "6JRpi8ZgfSo" "1lDZj_6bTVg" "gGRvRT0ysFQ" "FPGOe7KnopI" "EqMBsaU-AiI" "gQWgK_gppgY" "halLxsxCZbk" "eVjx0_dfuNI" "VS3TpkEdqaY" "GKIiZwUg00g" "qQ6xVTyZlSc"; do
  funWithParam $i
done

rm -rf rclone.conf
