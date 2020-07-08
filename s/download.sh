#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
#RCLONE_DESTINATION="/Blippi"
RCLONE_DESTINATION="/JunyTony"
#RCLONE_DESTINATION="/kidstv123"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
#RCLONE_DESTINATION="/Dave_and_Ava"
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

for i in "SBYN4JTjZb4" "aAIHMRzQyDo" "zZz7w5wQEWQ" "XsKburbwT7Q" "zzVL5JyhVcg" "MIOxRtzR9vY" "eaZSbyT09kY" "f5rvggXoEC8" "5K_dRAcvaWQ" "Eoih4ieays8" "doqmaNzLApI" "qOJCk8CFQ9Q" "9KeeoP8eBkg" "W14okp7mCyM" "DOcmoydw_V4" "EiB2OoJgB2M" "O5fdFbneY_U" "7dd5nkxTLwQ" "O8mNDeG3SnM" "cMOC1i4_qQk" "0R3YKBxWTmw" "WEqVFdC73a4" "IM3K05CDRRk" "dpsMwLT2uWE" "EMIJE4sqKyk" "qV0rFO-OW0U" "mAhW1MHmTTs" "WoUfnlb8vIE" "HOpxP_UwoCM" "ofTmBPj4uro" "EEBi200gcRk" "mSBJoRegyjg" "m-MJYx7Zo4M" "HCv-jL9p7ew" "dUVo-fEduwU" "JrvmuNJE0B4" "BHn1uVmj4bw" "ZZ9y9ROsUVE" "OD8nsKdlKkY" "pC7IAyAXrMs" "Wd9fGMQGlYg" "pckDSfqG7yk" "ZukbyGrBrWg" "-HJ45BAkHbE" "3i0kCtEXfXQ" "Vy_-LUzJJMg" "0xCpwiDWpew" "0Ig6hDcrEso" "azlVGEDrgds" "POQf5MeSH9E" "ZIHtbFmUWMk" "b8b8Kl9-TnI" "PXZQsvP3v1E" "0EqARtXM2vQ" "9GtIv-TFVkA" "kE0InPUjInI" "iOSqt37-6aM" "qdiVaBPSwa8" "S63msLYXa9g" "hU6YQf6VutM" "xbQvreKeV2A" "rov5t-aggeQ" "nfquwFBWPXI" "JpY6daK1qO8" "HQ3KYqgw61E" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
