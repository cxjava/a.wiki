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
RCLONE_DESTINATION="/EnglishSingsing/Dialogue1"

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

for i in "OJ1pCn0XK2o" "avghoN6QS_M" "uWgaabEb_gQ" "cisieLjHj0Y" "LsTuLRVKi58" "P9VTQV5CMus" "hrSjUYvO9iI" "4CjBiwDfGck" "EKVEH4IsKBc" "q6s5Pg9ws9g" "mqHABUNVm7o" "VZ5Lz_CncnA" "8wZi38lF28E" "3Sq8ibmgmS8" "zT5IiE9m9oY" "wy398w9QcB4" "pcWBtzTnpb8" "jj1kcfnOaN4" "feai5JCEzqs" "4QlNIYcq97o" "4RVWqBdD_Oo" "r_CgoRykri8" "xQ4vtGKEaro" "DH49FDlcynU" "4p3SogmVYpQ" "K-PhaYDMdA4" "omt1cezFHgI" "vIdMki7PIUY" "WT7IXIiNp9w" "Df6MucbSDE0" "spsBkRWrWC0" "_41JR_kVRag" "ZxFSUbsZiMk" "TKgs58s83Is" "Hwc0Eg-ccpg" "1qg_H7ext6A" "-0j1AOE5tOM" "AT0kRNB6eOM" "ptY3pOT-tks" "b-ZSICF_AOk" "j-XXk3dVeag" "pwj1cQiwKBg" "xb3za6PAXQE" "AA5hOCxlRaI" "zqAcFdsmtbk" "eUazfCkQq84" "XmR7IYeBe5g" "nsqfrAF7OLI" "w9DxgFO5i3M" "yWaVltUyDZM" "xYGlhOR86mM" "S6pRqjxD-fQ" "UFy02dqJCUs" "4xsRmYL_7LI" "P5Vi4j1F4sE" "f14VXicnOvs" "NFQx7P6D8zM" "6oJvyrRUPzA" "7eJHndmL0SY" "-fXIL42-qUU" "1qQHJBC3D7o" "H3XraQMEal4" "Y_kpOupcAsQ" "fdFjiepMk7k" "GRI5aWHjiBE" "_De5v2MJEBM" "aJLnm9jwY_w" "gtue7EAd_XI" "IWMMkp35d6Y" "49QFHWIky-k" "CtsG2klnuGk" "IfT4XhfUFkk" "iBbRRueIUrE" "tMp2cSX_nqI" "o7Cbn0PzVIw" "ltHM9ClvBig" "J9_Uknk4avE" "kOEsLO4ydK8" "_R7nrvhNmrI" "TR5RcutMu7c" "KKpmytQ8Qqc" "JZrEqSnJ59s" "aqMpREQdnCY" "KiNUkRPOpQY" "u-AUW72Rs1o" "gWOqA3pUaTk" "P12Ta681-gc" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
