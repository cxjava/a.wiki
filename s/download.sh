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
RCLONE_DESTINATION="/EnglishSingsing/Nursery_Rhymes"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"

  if youtube-dl --list-subs "https://www.youtube.com/watch?v=$videoUrl" | grep -q 'vailable subtitles for'; then
    echo "Have subtitles"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang en --embed-subs || :
#    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang en --embed-subs --exec "mkdir temp && ffmpeg -i {} -vf subtitles={}:force_style='FontName=Arial' -acodec copy temp/{} && mv -f temp/{} {} && rm -r temp" || :
    echo "merged subtitles!!"
    ls -al
 else
    echo "No subtitles"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames || :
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

#for i in "jCYoRvyTG08" "fHf2CxOQe7E" "x_maAPehJbk" "aeu9SVC9w4g" "DoYI5QoQ30s" "tRoh4zJZJAo" "_jV-8RE_d3U" "EGvdAnN8m1U" "C9GafLF1_Q8" "rljIGmkZqB0" "cHTViXmUixk" "4jyl3cochA8" "6dbbYQy8EIQ" "U2eGhS7vVa0" "plX3YJfVB4s" "Gm_hYf3KDEU" "I8V0Y5GAcY8" "ahZ5xyPKnQY" "Kh4UDfJWLw8" "dcfxyH7CNQQ" "9yvEJ7S7qAs" "VvUilHWzxu0" "eu6pjGKhgyo" "D3Hukdc6ve4" "RfAMjbaHMVU" "8-_GPPZZ7sg" "-7y4_ybRyYg" "IkIjDkyq870" "1Gy5kMlDIPs" "-ocVkD21huI" "wBJ_sD149qs" "qs8DZ5HoTM0" "7w4f-QDnMkw" "PS_Q2a61XiA" "Jd76gKMePcI" "kP98TTKiVGc" "221e38wzeFc" "SNSlQMGy54Y" "V8kQsRkF9mc" "v0QjJORZ7Hg" "p7tKxfzkQ6Q" "oT8Spbv4y3s" "59FTQnfMbIE" "kHkf4zEhT5U" "FaX7v2I9uYY" "51vBHY-3BuQ" "WxJ5BOV5JMs" "03XgDWozJOw" "gPvLv3geky8" "pngsFg36ydk" "ZTFfdEeB6j8" "OdjnQbXET_I" "g9S4YGXHG1k" "eWWDqQD0FSw" "svS0UikccrY" "IeCrbOnUbkI" "6nV0oZHo8uU" "qJVEpLK4gXo" "YRMvaIR79g8" "oEHiJsHFzLI" "3UVFaOoSeyU" "RDAis_wFjXM" "mef1gsdSu_I" "a9W4fEVTFHY" "i7bjpemlfxc" "o-haaJkZlbc" "kd8o_DTCs6o" "w0q3LaNayxA" "1o4G9VJAWdQ" "p9yIs_NqS5c" "uYzwtiymDN4" "MgqAQAvwqCU" "uUykQaCCAc4" "xYkxpzM0sJU" "r4BrRcWmOzk" "CThfI7_E7Vk" "y2dVHuNCXrk" "ZWu5P7OuMIE" "5P-89FdwlGc" "zv6uQ9wUYxE" "USh9VWF5vxM" "_tplbpIAPL0" "JlKANbZ7Vpg" "X4-61jfeD7M" "SHp4ftbMZlA" "Zm8zhzYsOHI" "ukoKq_yb9_8" "f6r1K8jAt2k" "Ja0xp2j_JhM" "kL7mbSnsdhg" "SOkrQN-4O58" "H6gTpZ-7a4I" "r67mDu3kJP8" ; do
#for i in "TDpg7aSpHW4" "r0yT8NHjV8M" "Gvjn-Se37Os" "wW0f53pPMLk" "r8h0TaaWKG4" "1GiD1LpP-7g" "Q-lZYLh-vFE" "Fhr5W5V2vTU" "CIx35Ld8c-Q" "fyCjxPp0T3A" "ybJbqAVCpVM" "7IR_m-lQGKA" "8kKDw1_AEc8" "hRm-MA_9oN8" "rZQzazLzd4E" "qoqk1bYKeC0" "95lwZF-fTiU" "WUj9lLuxPvM" "VmGcodFhgE8" "C9Jor7Vtf3g" "Uty7tCOwMvM" "Rbyh_YWJedA" "xYv6zJa-zKg" "xyOwUzFop4g" "VgUwQ8KhkcY" "KqzvQaAnkYY" "mdoqjZt0x_g" "Yc_KvoeSu28" "HrDfHbRoptw" "Bgpfg9sxQnc" "aUB2Q8JaEkg" "8t0sjSnKRuw" "Fl2iLFUmbKI" "0TQysrzkre0" "SfsHnPspUSw" "d7GxlK_6bKs" "NGlZjQO2R10" "LBvkbf5Cb8Y" "BU-l55x7hHE" "RzUiQJB6Pcc" "Kaam72IquOg" "QZEOxEuq2QA" "v2sEvji2Anc" "8IqTlOlPWrY" "Vo2iiToGslI" "TObXUk2NieM" "HuFz_xvsogg" "qsfP4rLrMzY" "Aby5XskK7hg" "xVSbd5Wo3L0" "EK3LVHGNDK0" "KbhdQQmf06U" "J0kelI0sj0U" "PEFeGryRqF8" "Btkptg6cn9Q" "5nHUoSRo9ac" "d0Pfgg9wRy8" "bjCEXHXKsNs" "Lwdi-8n_fNk" "3ISwqLDubEo" "QRfpyiVMF20" "zwtG1arDmAQ" "UaD8Ba6NFUg" ; do
for i in "TDpg7aSpHW4" "r0yT8NHjV8M" "Gvjn-Se37Os" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
