#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"

array=("https://www.youtube.com/watch?v=NiY-xCfvsjg" "https://www.youtube.com/watch?v=aSbs3edLFRk" "https://www.youtube.com/watch?v=nDz6UxlkpoA")

for i in "${array[@]}"; do
  funWithParam $i
done

funWithParam() {

  videoUrl="$1"

  filename=$(youtube-dl $videoUrl -f 'best[height<=1080]' --get-filename)

  echo $filename

  watermark_name="${filename}_watermark.mp4"

  echo "Rclone config detected"
  echo -e "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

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
