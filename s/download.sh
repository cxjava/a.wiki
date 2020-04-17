#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Dave_and_Ava_Halloween_Songs"
RCLONE_DESTINATION="/Blippi"

funWithParam() {

  videoUrl="$1"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f 'best[height<=720]' --get-filename)

  echo $filename

  watermark_name="${filename}_watermark.mp4"

  echo "Rclone config detected"
  echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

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

# Blippi all 160
#for i in "PKBtmAU0caI" "fdQ72fTORg8" "sRmByDMcMF4" "Qavd3I3kMak" "ClQShkPou0M" "JfETdDhaIF8" "abKZYpyEjD8" "X6k7sGUzprI" "bvVPBd3ZoxY" "Pk3Sj9bnFrY" "eGaNvkZCVQE" "8qRoI9XAYSc" "TLBR6PRi5Bc" "ZzoXzVbSFXE"; do
for i in "WcrIjf0Ps6E" "oCJTJPjmB8s" "yTTVE-gKadM" "IuaFBrlKdps" "2fOWFfpLYW0" "Dqq4H6JsP5A" "M6XAHFlLtFk" "yPC-kdaqZwk" "uSIb-Wbyx6Y" "rPe4yziWiOg" "FwOikFwEAKk" "ly0a8gwqeBs" "O1PnPqy1p7o" "mB69kHKFTkE" "3a-TKb6JUeQ" "OayHglz-Wd8" "008P7xqH8mU" "8ipdSaTf5v0" "W_rewgw5-TI" "llVuFYmuDvU" "sMMH_mzOPGA" "geUJvdBuIv4" "-KkJW8p2hPA" "o5-MkuEnDoA" "jxtlT5_RmOM" "stxv2HUxKKc" "DBr5-fceV3k" "dgc0yPumWmU" "YpVhF6DgbqY" "CkNV6Bv4ibM" "Aj7eeWBfkn0" "cO8SA_miz2c" "JG5gTF0S2LI" "cHCRT7XtQOE" "Q0QrhOEOAyc" "yrhqPCMhVh0" "bVGvmhzxmKk" "UdrG_UUNacY" "gTf7VFLXPys" "yUGt-ZtWsKM" "9zAcgU8R0o8" "M_n0HNwBHws" "II0hXVCsUsw" "kwqJUNFD9Ug" "EyN6X9LHXRY" "eTvrSLFWmLo" "eINQdeux2yg" "m23hIkyZIF8" "q5OOQsHi0zY" "ke5oxJLCezU" "3wYnMaahePg" "cSjNd2kZW-k" "2Ri-Pt5aYag" "YNEJz9xhNEM" "Nb0yhRLcBG0" "MILhzvM0cRA" "i6GUW1rpMIg" "U7ZTL1oUnZo" "YeJZ5JDNXQ0" "D235f-7xrCA" "iOtX7GRzCfE" "XlHzvTEstz8" "bXdAXonytoc" "tsX-xl4DysA" "WZ0W8aSGzZE" "L83OcYpiwx0" "1zxznpbpx-g" "hpVoTUmZIZs" "_9Vaw4TJkm0" "jL9uVBhEAzM" "8GuUeMCakFM" "_J0UxrNcrXM" "ACA_yL0lDA4" "eiIzLd9ClPA" "rygCGixasfc" "Ff1ecYv24-E" "Ku-ForS6G3I" "4i7j2npFOtE" "Fm6QLqWmpnw" "FCgcaTk3CdA" "yPbtfWYanMg" "MvF8QF10V1M" "NeKHJoukjBU" "LB8CzrY25ok" "rdJeIOI6COQ" "bflhzGveiu4" "Ky7H4CGPbvY" "kpasOkk1L1s" "vTihLOF5g6o" "teif6M9FjHE" "UqJID6cSVeA" "67JzSRnyXr4" "DH9EdzlaK8I" "OfunN2ZQ0qI" "JrxSHak6tZk" "YAguWAJTmBM" "_cVGrRNi_2k" "lTt9deSt7Tg" "0xTyKc6LGdY" "HgGz9VY3dqc" "fysFwSfdQzc" "b3frc7ofPhk" "9S2SvTj25IA" "Ls2RJUsBx4o" "MvVuFBHMTk8" "5_gY5yXAegA" "cEqu-KQPGnU" "xzWLoGdx3DE" "g8W6cD8rSF8" "KIWXcJ2wbyw" "UBax68QdHuY" "GozyJ8iPDVE" "9DWgnPo0oVI" "C9Z_YgbOLnY" "nz9c9ar4h64" "KPnJvpfTL-s" "zxr_ySlEO2A" "_XS3Qbr1XFA" "-TNffZPjLH4" "I4BbyVV2kxc" "WgXdJglxcRg" "7V4vLD1dgko" "0OV__vhIFCI" "DFpZjLH6qmg" "cji_1LMV2qk" "Vn5ejFWx0MQ" "D-L4NMHpBWs" "_a4hMhRVapc" "M-haNyBMdVU" "maj1iJlLz34" "P_aRaG-bTYM" "wvEwJ8WqUrw" "y_0FqC6udJ8" "ZyEnVLPhjUc" "fbfbzq6ue6M" "FPmzgh5BBpY" "QJVWEJaXFX4" "erdCwdtfDG8" "_40egYFxe8I" "JdTsVASnSMs" "9oom4JA91fA" "Jssdad0t0pg" "wbn1SNlQYcs" "a5R0qO5NynU" "xXfOvghCu5c" "FhZ3-VLkoGw" "6D4f6tmmB0s" "RKAJH9wEInY" "LNOzE1f0nUY" "MY4ULeQbkmc" "M28m5F5OFSo" "Of8_F1sBRNk" "SkfqAP6ByeA" "-e0vnVRHPrg" "eLtTyhFbA_M" "WtexxtwHeJI" "XtO_hY72jeM" "gA07ObAfGzg" "xLZUI9LkzOM" "8_V80B2j1U8"; do
  funWithParam $i
done

rm -rf rclone.conf
