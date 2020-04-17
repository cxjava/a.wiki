#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/Dave_and_Ava_Halloween_Songs"

funWithParam() {

  videoUrl="$1"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f 'best[height<=1080]' --get-filename)

  echo $filename

  watermark_name="${filename}_watermark.mp4"

  echo "Rclone config detected"
  echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

  echo "start download $filename"

  youtube-dl ${videoUrl} -f 'best[height<=1080]' -v
  echo "finish download $filename"

  n1=$(((RANDOM % 30) + 40))
  n2=$(((RANDOM % 40) + 50))
  n3=$(((RANDOM % 5) + 4))

  echo "time1 $n1"
  echo "time2 $n2"
  echo "time3 $n3"

  ffmpeg -i "${filename}" -i "${watermark}" -filter_complex "[0:v][1:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='lt(mod(t\,${n1})\,${n3})',drawtext=fontfile=${fontFile}:textfile=${textFile}:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.5:enable='lt(mod(t\,${n2})\,${n3})'" "${watermark_name}"

  echo "start Rclone"
  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION" 2>&1
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}"

  echo "start delete $watermark_name"
  rm -rf "${watermark_name}"
  echo "finish download $filename"

}

#for i in "kqI1CIrXynQ" "JkXDmcRJJcE" "L4uhn1HedTM" "XmgbEUTh6gc" "b087s44F7vY" "cTKunkEFZxk" "w0eJJUv9BEQ" "H-rTDaFhr2o" "wf6uzJ-XjvA" "n8DVwcnrSV0" "2ha1fXEg7MQ" "kYLRs7SsZv4" "e64bZ9c_kxw" "nft_kYth3B4" "6rWPGryk2xk" "5FGe-8f2fY0" "FosJIsuBN9E" "D58NrQXyTx4" "LccWovSJGRk" "wQKCbrooyck" "IGIGHr2pMj4" "aHN7mlZFvKc" "4tbNHErf8sQ" "HFypgjYXfCA" "UivjsjwDo8Y" "25WIA-7LZFg" "w64alSMBq6c" "aSXPTxafbPA" "ZYiPnxEsYEU" "v_DsIPqyFW4" "TlzXEwIB_co" "o_b3HciciLM" "pxOlne-ZWbI" "V3K0L-J1Koo" "kPiGsrwdxuQ" "g9xubmm3tgU" "GvrqKKLeN2Q" "5-CqFOBn_VY" "Ros6UL4dz_A" "dkJ9Htuzc68" "USJs5tbGXHU" "zS3OX7UUQQY" "swAubWEvjLk" "YjJNyFPJLjs" "ZGDY_39VWM4" "7yRzAFKviyk" "ZzlbkNsJvO8" "nDepQMIMh1w" "PSAkZJPMlao" "-kZNcYmDp6g" "PJYZTVhMNfo" "rqsvToXY3WU" "JbZJFx4Ll08" "6JRpi8ZgfSo" "1lDZj_6bTVg" "gGRvRT0ysFQ" "FPGOe7KnopI" "EqMBsaU-AiI" "gQWgK_gppgY" "halLxsxCZbk" "eVjx0_dfuNI" "VS3TpkEdqaY" "GKIiZwUg00g" "qQ6xVTyZlSc"; do
#for i in "WcrIjf0Ps6E" "oCJTJPjmB8s" "yTTVE-gKadM" "IuaFBrlKdps" "2fOWFfpLYW0" "Dqq4H6JsP5A" "M6XAHFlLtFk" "yPC-kdaqZwk" "uSIb-Wbyx6Y" "rPe4yziWiOg" "FwOikFwEAKk" "ly0a8gwqeBs" "O1PnPqy1p7o" "mB69kHKFTkE" "3a-TKb6JUeQ" "OayHglz-Wd8" "8ipdSaTf5v0" "W_rewgw5-TI" "llVuFYmuDvU" "sMMH_mzOPGA" "-KkJW8p2hPA" "o5-MkuEnDoA" "jxtlT5_RmOM" "stxv2HUxKKc" "DBr5-fceV3k" "dgc0yPumWmU" "CkNV6Bv4ibM" "Aj7eeWBfkn0" "cO8SA_miz2c" "JG5gTF0S2LI" "cHCRT7XtQOE" "Q0QrhOEOAyc" "yrhqPCMhVh0" "bVGvmhzxmKk" "UdrG_UUNacY" "gTf7VFLXPys" "yUGt-ZtWsKM" "9zAcgU8R0o8" "M_n0HNwBHws" "II0hXVCsUsw" "kwqJUNFD9Ug" "Iupwh7ExSxs" "EyN6X9LHXRY" "eTvrSLFWmLo" "eINQdeux2yg" "m23hIkyZIF8" "q5OOQsHi0zY" "ke5oxJLCezU" "cSjNd2kZW-k" "2Ri-Pt5aYag" "YNEJz9xhNEM" "MILhzvM0cRA" "i6GUW1rpMIg" "U7ZTL1oUnZo" "YeJZ5JDNXQ0" "D235f-7xrCA" "iOtX7GRzCfE" "XlHzvTEstz8" "WZ0W8aSGzZE" "L83OcYpiwx0" "1zxznpbpx-g" "hpVoTUmZIZs" "8GuUeMCakFM" "Ff1ecYv24-E" "Ku-ForS6G3I" "4i7j2npFOtE" "Fm6QLqWmpnw" "yPbtfWYanMg" "MvF8QF10V1M" "bflhzGveiu4" "Ky7H4CGPbvY" "UqJID6cSVeA" "67JzSRnyXr4" "JrxSHak6tZk" "_cVGrRNi_2k" "HgGz9VY3dqc" "fysFwSfdQzc" "MvVuFBHMTk8" "5_gY5yXAegA" "cEqu-KQPGnU" "xzWLoGdx3DE" "g8W6cD8rSF8" "KIWXcJ2wbyw" "UBax68QdHuY" "GozyJ8iPDVE" "9DWgnPo0oVI" "C9Z_YgbOLnY" "nz9c9ar4h64" "zxr_ySlEO2A" "_XS3Qbr1XFA" "I4BbyVV2kxc" "WgXdJglxcRg" "7V4vLD1dgko" "0OV__vhIFCI" "DFpZjLH6qmg" "cji_1LMV2qk" "Vn5ejFWx0MQ" "_a4hMhRVapc" "M-haNyBMdVU" "maj1iJlLz34"; do
for i in "PKBtmAU0caI" "fdQ72fTORg8" "sRmByDMcMF4" "Qavd3I3kMak" "ClQShkPou0M" "JfETdDhaIF8" "abKZYpyEjD8" "X6k7sGUzprI" "bvVPBd3ZoxY" "Pk3Sj9bnFrY" "eGaNvkZCVQE" "8qRoI9XAYSc" "TLBR6PRi5Bc" "ZzoXzVbSFXE"; do
  funWithParam $i
done

rm -rf rclone.conf
