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
for i in "CczVcZchMJE" "6i7z0VmitTs" "_a7nXrAIb-A" "KNOVphGXxJI" "fb-Lwn_h-rs" "T3GZpWW5jDg" "5A15gXz7s_g" "gSucJur14C0" "0T-I0Do6rOo" "G5rm2_dpcSg" "YtrEJC7vga0" "n_-GoyEUnhE" "HVgqdqjQJMc" "9_qi1xuCiB0" "MJ3GX4j7gQc" "OtMvprILMsU" "AhEzjatvINw" "MZ6cL4KK1PI" "NMq0dJBC300" "OPYouu3W5_A" "oCPMIFjFJJg" "7rYhLJSQU80" "pMW6TagZulo" "gXop0D6enAA" "uoGl8JSDnDw" "gvNm3oZjWq8" "6k2LIf8i_2I" "PEMR-4xCfp0" "jUFGfhNyXOw" "3pQWWI6b9Pk" "1RlnoSEMjDY" "iVo9VZOlz-o" "JJxbfM0ODMY" "sdgD_NK5LeI" "gn6mcVBkn1g" "xXcmM_N8QNc" "511MXZbWflM" "Cmx_S6bAhV0" "kNOZJUoltjo" "hTAZRrICvZo" "eZ-foNMWKzE" "tbqxwByHzaQ" "JGG9JIGEM9k" "FegoG-b7jFE" "vRkCEyw3GBk" "NreGFpb5U3Y" "t8izUzqWQgs" "lEfWrHH0LYU" "hD-2EV4MHNk" "TK9lMdRRIL8" "eEwJ4cscp_s" "QV5a5NmxZvM" "yToD3DZkf-c" "enOCzAqBCpU" "_1vd6lcK1o0" "y2UomavIf90" "p9pCOyFfU8g" "2v8SFO-jaOk" "Wv_CoQSuJV4" "5jY7DRJR7Xk" "DZq0yNoYDIQ" "YCcVhtolK7g" "0PohghFuYP0" "gwy-7ouabz0" "WR3HDrrAPcY" "LCYJJUylbyY" "i83SwfUJTys" "epC4y5xy5Ic" "gup0O5H_NAY" "X5l505u1Wbs" "xvCVYBKbUks" "4PDeJU4WSP0" "vAADDkfKjdM" "sfxLyKFwfLM" "AOAMu2YzACc" "GqpxrgdBwao" "sgnj6vBVZM4" "SsbCkzufmk8" "LYLRon4ppks" "tQ5R9szv_sM" "cOEl8FSp24Q" "hTDyWBWo3YM" "5TNmG7CM0AU" "dToV7DMpCTw" "a-ON5X1GtjM" "PcXdd0vRISM" "g9c6gx4wFCs" "Ir0xmeJ7c_g" "B7cAiYqJPkI" "Pp4HQE-D3BE" "hRfZy3pgMss" "8xiD4gXydgk" "Ax1TJER8UP0" "e3RuVmRw4-U" "CpnKmvGnm1w" "LJKkryjLTu4" "fo8r6E60AQE" "6XBpQvFEfTk" "s86-11Avx1g" "_P-K1e69d-U" "4ND5swP54EM" "eNAgH7oodiI" "2VIEmTvO_48" "PLun9Yg8Hvw" "932j6sPyMu4" "jmSqCugLIkI" "rIeFh3bXddY" "iOogKum2Fzc" "2OuWJH9fSuc" "OVx2W29RJ0M" "SueC9NCUXhM" "8z5bbT0PrEw" "nbb9KsyV-Ew" "LtsAGey4Emc" "AIeY2AIy_lQ" "rrNzt_OJwCw" "yzUYYmIVANQ" "TempL4nJys0" "PqnFwmVNlLI" "MWL7fFyldTg" "g2Gn88H9I4A" "Qd28psi01dw" "Vuw9sAN3_3M" "v_GhIrB5Loc" "3xk3lvg5i2Y" "5F8JtcujEnY" "BUFETh6hJx8" "ifoI0tJ1hR4" "uDgHvgk9mmg" "ylKZkh2p9zY" "T9-GJFu9lPs" "9uqwVmVBm8U" "bKio_s1KfM4" "ZvccucpMbnM" "jfRzYLwKzn4" "iaJU7N0hIt0" "KCKDfR_2MZs" "5ihPfRcxI2w" "Nglldei6MaE" "1OmHIcDJdUw" "8y2YY5dxU4U" "5m7cKBMIsWA" "deTxoMaH1q4" "fZQNPcsiVqY" "t42dxvxTLZo" "ZdscQZBYYOY" "GOL7mo6yzX4" "uP4YdW1Hb3o" "IzXyGxCz7EI" "hQ4UkkL6d5c" "m8r8-powfL8" "0ABsO98BOIU" "TSZzkYTdR_M" "kpDqpcwrwgE" "tbGrjKZliZQ" "YXsPN5JL2QI" "FRxTFQcERl8" "Pnh2ziE19g0" "OIkEs5RrULc" "8jRZ_Hv6jKA" "3icqlpvNlac" "vivk2P6K-XY" "W3TgDeLzn7o" "9dvZmlhp3-8" "v6NryYsirBo" "-aEqM8e-_h8" "13NE_9xRAMw" "Vsjrux3K5UA" "ZZyr8dn9uNc" "1vDl9kv9_I0" "H5EL1eLYaow" "zYLDSHsoo6A" "m1k5JEzjxQc" "PPJD0-ytjxk" "1nZmsrP4b9g" "UHWJKxAYAgI" "To_5GJQprz4" "BTgwtrXNEoo" "TZKvU91D2B8" "UZarrDL7dVs" "LzAqw1mpFgQ" "h2zR44zNVkc" "OD7TIJIH_tA" "Zpu4XdOrlAs" "jrXajKm5X1c" "MCy5eq5e6DQ" "aV22s97UALA" "KtM3qvlt1m8" "QHnrVThN0nE" "ClSsKMRy-FM" "vueCosxfdzU" "naXOCG4N1OU" "36Fe09yWDL0" "Q0eVXn3FQ9o" "zknUVQMsLX4" "vHokZXp1kMA" "ARxBwepSakY" "b-EW3NtTl4c" "4zl_j5zXTIw" "zY2C2hVU_kE" "0KMmnAwQ5aw" "bB1mNqJX5jk" "TlhH8Yb3zCY" "35zAjteLqHY" "rOW4UI04byM" "hW87-9X67Fg" "4Q6SvsnYqeY" "F13_3MST-Pk" "pcOB8O3cYW0" "lSx2TGR5hsY" "ot1N8g5FaWo" "hfxJkW8nGHY" "WICqwjDNHyw" "jy3y2QgSRoU" "qn3o96KTHRs" "Iws_f2V0ZUI" "AMYbRfGzvDw" "fAtEOfmQe9g" "-K2yxvufy7A" "TKAYtop59JA" "Og1IkbszXN4" "FRtMpifbuYs" "LaXBgj_10gQ" "8dQ_bOSmB7c" "e-DCx4KJMb0" "5CtcfE9pR0U" "3ruGIDgsTbI" "_p-UrFSVjsk" "fFSRnzMM3Xk" "gYt-dwdQ_VM" "PNje4FvCcDc" "42w11dp467c" "El_BJ68oQDE" "KmX1ziZ-s7M" "ScZhAH4nR5A" "UP01_OO8HMc" "Qg7MRdhBMyc" "17u-pxT2fbg" "nnxfwRl1AnY" "Y1GcTui1W7c" "zi5jHNk2tsQ" "VvGK_zRrzjs" "K05XNLfQosM" "Au4KLTphEPw" "HQZhF1KN3HQ" "AJPp5elQ5gc" "OZzLjw-un8s" "hPDkx0qxuFw" "iYEfzhkVxtU" "Qu_EPd3ySkk" "yvqCD__DP9o" "tWQ7YAF-l_Q" "IyUjkAqDi_U" "TdymYgOJJwE" "BccBSq-XRj8" "wOf4zrrw8Pk" "YCf49BjQ-a8" "kUO6k4S-TAI" "G03w5r7sQSY" "sLJIUrdVlpg" "8v5m-hDgb8k" "vEDnUaLeHRo" "al9RjK31c0o" "wpzZIsEhFVQ"; do
  funWithParam $i
done

rm -rf rclone.conf
