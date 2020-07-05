#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
#RCLONE_DESTINATION="/Dave_and_Ava"
RCLONE_DESTINATION="/EnglishSingsing/English_Singsing_Phonics"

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
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames || :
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

for i in "uXtFMuCPn2g" "rPqhxhd0iJI" "tPS4VLz3J2Y" "-WJMWxDGUnk" "JacULsEjphI" "3B4VvPQiHa0" "J_89TUoYBV4" "C_UZYYMNeQ8" "JqtES85TKjM" "ymLtdRVQImI" "Ze4kSoGpAqk" "3Ot_xO8sCa4" "WKwKmArZxJw" "aF-N5dyNkto" "cirE1Yaz218" "ZAbr9Cpi1FA" "2tQCRuFvAdg" "Iit8vWsGim0" "LOQMyLTExvY" "VsdnkXjybAQ" "qD-t5ozC_9Q" "qcSDM2f_FA4" "CcapHEtGYUI" "ANVFQswEr9I" "JL71zOW84eY" "ipLJbSr6rC4" "LKOKL2laUQ4" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
