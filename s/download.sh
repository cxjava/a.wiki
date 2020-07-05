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
RCLONE_DESTINATION="/EnglishSingsing/Dialogue"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"

  if youtube-dl --list-subs "https://www.youtube.com/watch?v=$videoUrl" | grep -q 'vailable subtitles for'; then
    echo "Have subtitles"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang en,en-US --embed-subs || :
#    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang en,en-US --embed-subs --exec "mkdir temp && ffmpeg -i {} -vf subtitles={}:force_style='FontName=Arial' -acodec copy temp/{} && mv -f temp/{} {} && rm -r temp" || :
    echo "merged subtitles!!"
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
#for i in "aW6LhoNc7Vc" "OaVSRsjjWHE" "BUrw3SaM6UU" "70Xlc2jw_GU" "H_1fH2H_m4o" "AFbzY-3zp6U" "zQ8Ob9vlJpU" "OgD4CUsdzBE" "DZ8tJg6MZAg" "hVBKIUesexw" "moYHHc7n5F4" "DlMZ5nsug5c" "4lyV025LOW8" "jL1qcmGQZTk" "oRdj3XeM3z8" "WoE_bQMwOLA" "qaSTZsCg6v4" "Kh5mwnhGfhs" "AJo7OHv1SZw" "im6ikpMDJXU" "M7y6YVxrbiE" "GhsUVXz1324" "YQJJXj7wxoQ" "cvhl0kZj65M" "ivCOgN6poe4" "aHgK6Q6ic0w" "7FYxwlKH4a8" "V1EDs7BHX6E" "NCkP4__wuhc" "DUJk_BE0fTo" "nlZ9pNl_cnA" "3AUFYVhx2e8" "9sdUwY7STH0" "iZI3r2u8nWc" "tHueqvy8RMI" "3BYJ8DSZP44" "7TBYNFVGTqc" "03WI-YycJxo" "C4M-Iz9aNII" "fQtznTfE3J8" "ycCnXZns8-c" "kY-6f8GHs9s" "1Ff-7c5ft9o" "EOk22TpbzuY" "O0IwY0qlgSs" "eA2vzJoL9X0" "yLmm5To38zY" "fR06RAYkpo4" "dKMNwK4uPBI" "UiKJpcDYduY" "gYNRxDa793o" "pellRnjjRNc" "wPr6VPhxBLQ" "TpF6hELFDX4" "GVfp0KFLvxI" "FCz93j7I3P4" "gGm4tz4HPTY" "JIpuXozqaTA" "d8TmnH_hBko" "be2CtFS4i_M" "LWqgzsspYg8" "5Y9BYa8hM9U" "gv2On6AjPfA" "G_8b8lgQpnA" "HmqfkMAfzkk" "rlMb91t5xPs" "FgT6gvzZ_hU" "DQR70scb5i4" "kMLJaDJIkYw" "iYleSuDaM7w" "e6j7vyLtNNM" "j0cedgI1QEE" "6tr6h8gd0Dk" "gM07IIVVDaY" "9C1qj06xduo" "SqQJzd400FU" "LGSeLQMSjHo" "hDfPQsYMASQ" ; do
for i in "vdsex0upWy8" "5EOR6u20eh8" "fgXbwzDM14U" "sjISX1HxCsI" "cjtu_E6tSHw" "qk3iO7HpYbE" "5hP9Zx2Q4sU" "VSWv1jrKtqI" "asaERXk__GY" "Soks_tBIX9c" "AIhNJH4hg4k" "NERvH60UcHQ" "ZO-sf8ra388" "0PXBw8zxJng" "CiKt3Hsfo-s" "sdRFq8rPEyM" "cv9cAJ5BtNQ" "ZUVyT8aFN2w" "k5j9R7-YvyU" "TGa5TaF23rQ" "W4-p4VLe6f0" "U_cIEuJQqio" "FZBjuwqn4xo" "to9m3JP-K3k" "stTvuEKY7ys" "sZl3cZSEuP8" "KKh_CallEp8" "tgVtVoxzwDI" "Oj0M0k5WE-M" "uAw2Xtxz9kQ" "0V2kuhCjRPo" "JjuxgH6yj9o" "LnnmHc27hFU" "Za_BKuLOEns" "uhDrh-UYaqY" "O60JIzZRP5g" "aStUmAZ-llc" "4tvZ-J5AsfM" "RD_QhEUeAHc" "LlC-Trk54Zg" "UL9JNoI48tY" "JK8sPSsLDKM" "eRTURvSud24" "jeLXR4cJuLc" "50Jr-FVw7PI" "qh3Ra7nDnqI" "O07X1XLK4tM" "rvjVY2Z-8XM" "avMCZt0PIt8" "vtBtTXhmYFY" "dQGmL6jYqpA" "GS3_Qzlm-xg" "2jUklgVA8xI"  ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
