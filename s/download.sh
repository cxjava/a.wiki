#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/Dave_and_Ava"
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
for i in "yTKTGez7XY0" "WbUP2PO9gFI" "hVSa9QVllXk" "zPRJ4WhX7kQ" "8CMOouiDIcQ" "3twyZU7vuJw" "1JPZOIQcjAQ" "giOu1Cc5RZE" "x4hhJ5HoHcY" "z1MxdSDHbK8" "zSb0vsImVK8" "vQZC2r29sCs" "GYz0tfiO0HM" "Dso48e_YBR8" "_aRyn86sofo" "3yG8_HJLwhE" "pWXwHvh1GW8" "ie8JQLLisao" "kqI1CIrXynQ" "TWVgBZqPmlc" "TDyoG61vf3s" "e8kCEdMuNkg" "JkXDmcRJJcE" "0rULYy26zjM" "Om6fL5BTHyM" "9MI0hznOTyY" "L4uhn1HedTM" "j-dkPvMLVCs" "pcytYBxe86I" "HXaT6FWBQMM" "XmgbEUTh6gc" "_PAyP43WlJc" "M2UOuJX0ljM" "nE8ULCHsy1s" "b087s44F7vY" "tpVpUet9SF8" "iVpzFEpoLao" "ZIo4vZyLo68" "cTKunkEFZxk" "E8HbtsJzYkE" "WPE_-VO4vkc" "7LtpM2uk27A" "w0eJJUv9BEQ" "G7MYIR7olUw" "CFld6mDXiI4" "TShuR2ZtzwY" "H-rTDaFhr2o" "tzQH6sz4Msg" "PjUiOcSJeDI" "pK2ICue_z8w" "wf6uzJ-XjvA" "qsTaCvRSUpM" "JzHjfykKXCM" "n8DVwcnrSV0" "OyfGW7GRdfQ" "RtPAPRJDtmc" "rm3SKAeYrVI" "F3aK_LAet9E" "T47qVN8g4UI" "WBc7tAMQcdM" "2ha1fXEg7MQ" "IGBujFBFqlE" "YFLt_5O-VFA" "_4OrqKbsFmg" "04yxn3p2LsM" "iQICTtPz0mg" "kYLRs7SsZv4" "2-QZD2d-QqI" "UIhDar8_BbE" "rLQMhjXYYMI" "0EDD5J_kAIE" "wXZ7lr1dCew" "51LGEA_5Wvg" "gy8Wk_a2FGc" "YfF9VQmJoi4" "rDFLay3VQKQ" "rioaDKmAKnQ" "7ORcApUXMT0" "qmYh8LYW8Rg" "AmSoqREFS0c" "T2-B_LSCfrA" "teGujBdxqPY" "s_Il9MyLzGI" "DxmJ-HnwjPg" "39AtvZDK7vI" "TO9yU4Hyjto" "e64bZ9c_kxw" "_h6bwhQLm70" "5C9A5J79pcc" "4puWEgMQ1ZY" "7E8FcaiUYPg" "nft_kYth3B4" "9AFEA6xNHTU" "itnr77QnTV4" "-uAy5o_Nco8" "II_YrfWjNRE" "8qRoI9XAYSc" "abKZYpyEjD8" "qa9PJz6PqVg" "O1RumsJ4lCA" "sRmByDMcMF4" "6rWPGryk2xk" "aGekd6giA-o" "pnSBH6fwwgc" "zUETbgWvkbM" "5FGe-8f2fY0" "uCcn6ZILQG8" "UAp9HtnXJng" "8jMZqPu3sDs" "LrqP_3IWios" "FosJIsuBN9E" "FmAE38332Sk" "hQa_iur7NAE" "wzC5XVzKyTI" "D58NrQXyTx4" "rDmu2cki2II" "2QK1bST3ijc" "GcsjhHhVunI" "LccWovSJGRk" "hq7EGBbRRgs" "JdQZC2XWRMs" "NnN-opv07g4" "wQKCbrooyck" "1yoAD79QoWw" "2WQ8KWNebcc" "JVI1ljbuj6g" "IGIGHr2pMj4" "eXuKMF86_eY" "aVmEuPqQxhE" "AQQ0Mm3ulwE" "aHN7mlZFvKc" "1eV2Vwgvax8" "QW43zLIF8ac" "hJtp4cqRujI" "P_-ITNd3zKw" "4tbNHErf8sQ" "fTy-6Wt27ks" "0gQbDvLuaLk" "UhJHvzwhHNo"; do
  funWithParam $i
done

rm -rf rclone.conf
