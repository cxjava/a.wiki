#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/JunyTony"
#RCLONE_DESTINATION="/kidstv123"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
RCLONE_DESTINATION="/Dave_and_Ava/Single_Nursery_Rhymes"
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

for i in "aSbs3edLFRk" "NiY-xCfvsjg" "nDz6UxlkpoA" "T-ufbnea8fU" "JysZAbzYT9I" "kvOTKoEildY" "nXbU-erJTZU" "2jK8x2xIJE4" "7f7Hn_WiD5c" "R40YBMOCxqg" "ZXbB_IM2d68" "Cr2s_J2DWkI" "ltqFIWWQ8Lg" "z7GH2jsYOTI" "nXdn4xJlFNo" "hVSa9QVllXk" "z1MxdSDHbK8" "3yG8_HJLwhE" "kqI1CIrXynQ" "JkXDmcRJJcE" "L4uhn1HedTM" "XmgbEUTh6gc" "b087s44F7vY" "cTKunkEFZxk" "w0eJJUv9BEQ" "H-rTDaFhr2o" "wf6uzJ-XjvA" "n8DVwcnrSV0" "2ha1fXEg7MQ" "kYLRs7SsZv4" "e64bZ9c_kxw" "nft_kYth3B4" "6rWPGryk2xk" "5FGe-8f2fY0" "FosJIsuBN9E" "D58NrQXyTx4" "LccWovSJGRk" "wQKCbrooyck" "IGIGHr2pMj4" "aHN7mlZFvKc" "4tbNHErf8sQ" "HFypgjYXfCA" "UivjsjwDo8Y" "25WIA-7LZFg" "w64alSMBq6c" "aSXPTxafbPA" "ZYiPnxEsYEU" "v_DsIPqyFW4" "TlzXEwIB_co" "o_b3HciciLM" "pxOlne-ZWbI" "V3K0L-J1Koo" "kPiGsrwdxuQ" "g9xubmm3tgU" "GvrqKKLeN2Q" "5-CqFOBn_VY" "Ros6UL4dz_A" "dkJ9Htuzc68" "USJs5tbGXHU" "zS3OX7UUQQY" "swAubWEvjLk" "YjJNyFPJLjs" "ZGDY_39VWM4" "7yRzAFKviyk" "ZzlbkNsJvO8" "nDepQMIMh1w" "PSAkZJPMlao" "-kZNcYmDp6g" "PJYZTVhMNfo" "rqsvToXY3WU" "JbZJFx4Ll08" "6JRpi8ZgfSo" "1lDZj_6bTVg" "gGRvRT0ysFQ" "FPGOe7KnopI" "EqMBsaU-AiI" "gQWgK_gppgY" "halLxsxCZbk" "eVjx0_dfuNI" "VS3TpkEdqaY" "GKIiZwUg00g" "qQ6xVTyZlSc" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
