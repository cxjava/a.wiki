#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"
RCLONE_DESTINATION="/BarefootBooks"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"

  youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames || :
  echo "finish download $filename"

#  ff "$filename"

  echo "start Rclone"
  if [ -f "${filename}" ]; then
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
    rclone -vv --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION" || :
  fi
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}" || :
  echo "finish download $filename"

}

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

for i in "112S-Ql9A5M" "25_u1GzruQM" "3vaxKkWRsiM" "71hqRT9U0wg" "7S_my0LLpEs" "8eSxrPzoZY0" "9--t3zl4NkY" "9O_eaR-8bgI" "9siyDPch-6c" "_qAngsMJD3I" "arCiAbqpgdo" "BCPQp_k78QU" "C6ljGXMMB-g" "cSw50Jw0H34" "f-EsQHr2TQ8" "G3G3bhLoZGM" "i7l9ts5rijs" "kKClvjPCgUI" "Kpoze1QKOCY" "Lj_odhwo81s" "LjlwUnVXQ4U" "Lrd0TiER_J0" "MdTVlBlu0gA" "ODftYTD3Rbs" "OLc8_B2n_Fg" "plvY0quSyJg" "R1Qn2bcZRTo" "ReOp9Oe07v0" "SAHy_2IFFGA" "sgfZW7t8EjM" "Sr1sQ7kGYlY" "Umu58RxNL7I" "wKcrsv_t8Ko" "wTis7njVmD0" "x8tHwQ9Qwzk" "yhQkUowpNNo" "ynlmvWAdCug" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
