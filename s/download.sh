#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
RCLONE_DESTINATION="/Blippi"
# RCLONE_DESTINATION="/JunyTony"
#RCLONE_DESTINATION="/kidstv123"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
#RCLONE_DESTINATION="/Dave_and_Ava/Single_Nursery_Rhymes"
#RCLONE_DESTINATION="/EnglishSingsing/Dialogue1"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"
  subtitles=$(youtube-dl --list-subs "https://www.youtube.com/watch?v=$videoUrl" | tail -1 | awk -F ' ' '{print $1}')
  if [ "$subtitles" != "en" ] && [ "$subtitles" != "en-US" ] && [ "$subtitles" != "en-us" ]; then
    echo "No subtitles  ==>${subtitles}"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 || :
  else
    echo "==subtitle is ==>${subtitles}"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang "${subtitles}" --embed-subs || :
    echo "merged subtitles!!"
  fi
  echo "finish download $filename"

#  ff "$filename"

  echo "start Rclone"
  if [ -f "${filename}" ]; then
    rclone -vv --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION" || :
  fi
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}" || :
  echo "finish download $filename"

}

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

for i in "Dppjy1FIqXo" "Ji8y8hxwPCw" "hGAjvgsBZqU" "yqgNaS56A2c" "pU23fJRMlN0" "yjujwqaYqiI" "uqBJ-OCpAfo" "wV1U4gw0ikg" "BjNEJYDhNpI" "dRbP0c9yzRI" "60z6AAil-kQ" "LG5eOcXp4Qg" "pFAiMOWlmQM" "eOtSFVwqd6o" "BEy35nIRE5Y" "vAjkBbdo3ko" "fH0v932zESA" "JHbX8pJNEgY" "hxUaE-lZ4U4"  ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
