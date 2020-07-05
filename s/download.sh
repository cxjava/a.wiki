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
RCLONE_DESTINATION="/EnglishSingsing/Kids_Vocabulary"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"
  subtitles=$(youtube-dl --list-subs "https://www.youtube.com/watch?v=$videoUrl" | tail -1 | awk -F ' ' '{print $1}')
  if [ "$subtitles" != "en" ] && [ "$subtitles" != "en-US" ] && [ "$subtitles" != "en-us" ]; then
    echo "No subtitles"
    echo "==subtitle is ==>${subtitles}"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames || :
  else
    echo "Have en or en-US subtitles"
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

for i in "SUt8q0EKbms" "LF3crlV28xA" "ybt2jhCQ3lA" "S2hX3N7mHYk" "Oxw6FoUNeT4" "v0hN3UP0PQo" "tksBMUzZUAs" "85OIh59Bhtk" "aEM9d_8_i0k" "9DudksqYoWw" "gOO_1SE5k_A" "K0yyw8Fk1Uk" "4c6FyuetSVo" "o5jZIswSfSE" "LNajQTnZviQ" "5xZYFPJ0fps" "qD1pnquN_DM" "448Lxex55sU" "owppK-GHPTU" "LeiZGYUwOYQ" "jbxXG6hwcRk" "CXKj7bm4Ops" "Q_EwuVHDb5U" "FHaObkHEkHQ" "EfD2k9beP-4" "2i4CbCINjWA" "AnZxeX_8mVk" "AS5nhKzaOqo" "R9intHqlzhc" "OEVgB870ues" "r06kDev9D1s" "EMQC0GaP3hU" "sD1-rS_TM2o" "pkjJsYsy5cA" "IwBe7e8d74Y" "PKFgBK5fbfc" "BfegL6UbX-0" "N1o4oOXLOZc" "LhZ2N5KAWak" "RjRbX4UTOG8" "Lu8E13_Irm8" "L_rzvbkwYFw" "BXWNhq-lPD8" "d8SbAkn3uvs" "nUGX9zQg2rs" "4TLCGGRWnCI" "aSdnkKnL6Ys" "U5q--gohexQ" "dk8zDjQT0aE" "R69YKFmlcnA" "utwgf_G91Eo" "wWRSjxRFY9k" "54UN6ML9nL4" "54eYmGDlChA" "P-uwIskha3M" "BOGTMLiRzdo" "x39KwsXxl_0" "SaJpgNlsh38" "hPTwprjSzZs" "s1yGXu9K7aw" "Kg__vXsU8xw" "pZAmG993mew" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
