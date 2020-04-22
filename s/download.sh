#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/BabyBus"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"

funWithParam() {

  videoUrl="$1"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f 'best[height<=720]' --get-filename)

  echo $filename

  watermark_name="${filename}_watermark.mp4"

  echo "start download $filename"

  youtube-dl ${videoUrl} -f 'best[height<=720]' -v
  echo "finish download $filename"

  n1=$(((RANDOM % 30) + 40))
  n2=$(((RANDOM % 40) + 50))
  n3=$(((RANDOM % 5) + 4))

  echo "time1 $n1"
  echo "time2 $n2"
#  echo "[0:v][1:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='lt(mod(t\,${n1})\,${n3})',drawtext=fontfile=${fontFile}:textfile=${textFile}:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.5:enable='lt(mod(t\,${n2})\,${n3})'"
  echo "time3 $n3"

#  ffmpeg -i "${filename}" -i "${watermark}" -filter_complex "[0:v][1:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='lt(mod(t\,${n1})\,${n3})',drawtext=fontfile=${fontFile}:textfile=${textFile}:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.5:enable='lt(mod(t\,${n2})\,${n3})'" "${watermark_name}" </dev/null

  echo "start Rclone"
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
  rclone -v --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION"
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}"

  echo "start delete $watermark_name"
  rm -rf "${watermark_name}"
  echo "finish download $filename"

}


echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf


# Blippi all 160
#for i in "PKBtmAU0caI" "fdQ72fTORg8" "sRmByDMcMF4" "Qavd3I3kMak" "ClQShkPou0M" "JfETdDhaIF8" "abKZYpyEjD8" "X6k7sGUzprI" "bvVPBd3ZoxY" "Pk3Sj9bnFrY" "eGaNvkZCVQE" "8qRoI9XAYSc" "TLBR6PRi5Bc" "ZzoXzVbSFXE"; do
for i in "EJzQyqoyHMY" "EFKxr3Rbq7Q" "0GHD3WkyGVM" "DYNYYZmutCU" "iJK-89mbn-Q" "LOlheLvy8PM" "k5EmvL6uVDI" "C0Xa2XG_BDk" "f19i4E3Zu_I" "gOtxDfNDwT8" "RDf5WJS7Cns" "pkHwdaGxdEE" "oUxibNnBFkE" "ZTlMp36MUAo" "6awm0bstG_E" "jFW1eoPiG_w" "ulsc_NR5yRQ" "ecPbWAlgVRQ" "3BbmOaTdK3E" "FaJCHwz7HKE" "wZS-318p0rw" "-ye_fin9gEc" "juRxaNckfaw" "k3q-hzCRO0E" "DppcdjUQkPA" "fJoESwdKE9w" "ycDiEZDY2V0" "7OlmqYP-mhM" "MMtibfobUDI" "cVa8SBjcxhI" "QxiZ2LX0a0A" "k3PDBQkV0wk" "vE2T1vSoj3U" "ON6jMVmtvBI" "0_Q3ZnyDSaI" "Ff3zfkm9aDI" "73vvYiGEwxw" "Cb7dJpZRD0U" "eQ3YnCHJ3Q0" "HpvHgc425_s" "_VuW5o9Zo9w" "upy7ewx6_SU" "4nl6pjdGNo0" "7m8MJ-X9as4" "f_axDOniVZY" "mm5qLBb89VE" "YaS_FLKn0Sg" "6rO4mHnQREo" "LoDgoDQSE48" "rFu1VUgNd00" "DPAa3GVLSzQ" "pqPGN-Hr_hY" "Pa4OHJcNM08" "0BNS7p_fT18" "UAxWOheGA38" "YgG2PY72uwI" "GMwzvKHJmcw" "hwVL5DjxaG0" "kXQty6TcNNo" "_4pdc4t_d-g" "_ld0kd99GSw" "Y2dsjvNteQ0" "O8OFJHhrOFQ" "3vjY8dgKx1M" "1vFx2lzV5Lg" "e7wuxXLWHy0" "XaHA-31AHvI" "z3PsfHZRo6M" "oPwe10JlrNc" "fE_T3E6VbY8" "-7G42t1tpew" "GV1jM0RxARs" "o7XFHkzapgs" "_sLu5FGddlg" "GMngzZQovlU" "gOanGyftCc4" "tYG8g0gMaaI" "8oQ1jVex91Y" "qEfth8lJh6A" "no-H1rTbEQo" "PBqdQPkrES0" "0o9Y3505-aU" "dQVoXYsv4IQ" "VbFxCrk2wV8" "nPemZemC8lM" "VrDLHnYneC8" "jehmFAi6b9Q" "aAXI6MyHUkg" "bYuI8Vc76y4" "54hl6X3HxKs" "RvwO5jUxWtI" "IInp4B5oHtA" "Ics286UP65Q" "1r-fc07GZCY" "LSesQ0GVyUw" "1s78c6-cfW8" "Jrk7KCa8rs4" "-WDcZ35VdjY" "ln_dVgnxPmU" "IDfcLAko3NA" "ZtytYUmL3bk" "Zm59-tuX2is" "9SyGIjXCG4U" "I8izEA9TH0Y" "NuKN-xCzKcM" "Zu5YnI7QoR0" "qWiss8yYB9A" "svVXLoxSQio" "RlUBA54lBj0" "yeV63e52zgA" "2-X8FhEUu-4" "NwY_TgbakaQ" "Zvox6XPQ_Js" "ryEmkMY0kKE" "SGeTawaw_yw" "lW1JcjjxCmk" "XShGQmGTRqY" "5m38pJi3R8Q" "hv6jDB4ng-c" "BOKVowJWtV8" "_KZ1lUXZqYE" "35fjNMN7Qww" "QW0abX_l_Y4" "X2UVMB4AlZc" "_Kf3J1NThi8" "styQNip0o6k" "b6I97PSv-Ws" "3DVguA5vCVY" "DyuZXFgLsUA" "NfNFCf9thC0" "WpolU3CR6dg" "qduXJfXykrU" "sIzfFp-QpLI" "slEB4mVYGlk" "2WmFzInMfYM" "mUonf7hWgVY" "oxSNi-1ZQWU" "f7wy5DWM0jg" "tNu7XexXQ64" "0eHae2BeRCU" "Uoe1UwdjCQk" "_RZDqU-S6bU" "v1luqyW5Gto" "3qCSjxk1HBo" "gRjpqP3lkEw" "QWNI856s60E" "_F05wSKrvvg" "QmuPslsqVTI" "iqyRkuX2NKU" "JSnmglLq9Sc" "R8QXHikGH_s" "kLU0mS1Q048" "4UDqjzK8oas" "hzezW5-Fr1Y" "EBgw9OiPj-A" "ctGww3W7JJA" "CFCzct6Un4g" "vnNjTuZHhrI" "RiM4cS0vGKs" "uwEd4fzVPk8" "eSvKdZWox0A" "OabXXIEruh8" "6rh42otH5ew" "ft3RisHWcM8" "vcpg00f9Pac" "t8ZgzqCXALM" "DaIv-8hhu5c" "xU3sXcdvpQg" "CN_8krfq91o" "aR2DB3HTZTg" "YYsTwfM-X-o" "kR3umyM-J9E" "s5qjO7gwSTQ" "c38bODYl9sM" "7XOauUpQKCI" "KE_w1QxJNfg" "77BU4t50dmY" "5Qmjhffjwz4" "DRyAMoZcdug" "_iRc7L5PjOQ" "E3_PleBcppY" "bwnQANdhPXs" "bp-0w9eh6h8" "OxJ0FuCgNOc" "MdLqmBeBxjs" "ti3vj2wVtE0" "rc4b3PtuBVE" "0XAqDT13SJc" "a7V5d8skJo0" "All2ZGkkTKo" "YRt34BDkft0" "fseQZuqKYPI" "zUPXm4hWOqk" "aP-JQalUodU" "IIe2aSWFR80" "mC79LLqb_G0" "-Ke5ztIRJ58" "PcORoDVa2OA" "GOcy273tC3Q" "Cs_HLoqOfX8" "mbcGm117ABw" "gsaQ9hjseEQ" "EfOfK9cS1vI" "Ip6krFGIYcs" "mHXwiOYuG-I" "13xaI0cDs4o" "2djXIq25luU" "G8mNWmQODmM" "rLr_xT0MVpk" "j-7UyXxoqx8" "VKbkDxT3Zvg" "cmruLW9ssbw" "9-HutDAaVWk" "xpLjXYQEvAE" "rhjlH-dZEwI" "SejGlMZ6BMM" "iBSxOqo8Leg" "iTo2J8GSUmE" "lvPGPpiosfk" "yuSvbiGrYWQ" "p6xW3Y1boMg" "MzmB9C3fokc" "xn61hDuj2nk" "QHe1eAOmZNM" "Sk1xirMSj50" "isg5Qwa5_1A" "GYUewJ5fC60" "V_a2EvImDgo" "uSPoTm-tHmQ" "VgOVU451D6s" "zXK30zjoHug" "-bN3gT3TViI" "0hq-UmdB5jE" "ppt7w_21054" "zv0S-c-5ZF4" "IE3wNkiqXiY" "kHEhS6sJ3aM" "J2pUVYfpdQ4" "W0o5s5iMyTU" "t-B3evds-H8" "h90uzQxS8W0" "z-j5pe966_M" "cSRw7nWrMHs" "SH-HxgggMmc" "iHco2eVxZ48" "GIyeNrp_9Qg" "21yV47egfXo" "UG52GzevfPw" "nkmKzKjhb-8" "WjGOrEsDqEc"; do
  funWithParam $i
done

rm -rf rclone.conf
