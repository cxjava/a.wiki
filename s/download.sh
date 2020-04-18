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
for i in "jwL8EfZGxT0" "bFA15Y_VEiQ" "U2uJeEJVRBs" "uM73eNe9uRA" "aMUCeUzi-GQ" "4ZvccIHyMPc" "luK-d4qatoI" "KlbXWzZ59k4" "9_LTbIHIgOY" "d8fMDhU-NHI" "kc5I1Kb88yY" "hgUV6jAwsEQ" "qlvuo_Trsnk" "97ZPSZu1grg" "e2S86QvUQIY" "k4Hih_00KT0" "oCdpZMh1Ea8" "PsyyUREmdV8" "HFypgjYXfCA" "x08yatzOEVE" "7srKknBWatE" "OmKlXfyHRSc" "H4YvUhvr7gs" "hrRRgtrCr68" "T3tPL-GrIKY" "JRxXA1iq-zI" "UivjsjwDo8Y" "KkankXz1PbI" "dYs0544Lms0" "ITLr-FWoJLI" "asKz20MEBnA" "25WIA-7LZFg" "F-28HzOrW2g" "iLZ9vWKi_3c" "W1S9Eqc2--o" "VMhRQEXMPgw" "UZC6aAOlKbA" "upvRVPwJgBc" "w64alSMBq6c" "iq9HIQny9s0" "_fkBCV6IgEg" "6Y574jLQI30" "FFW5GbRTvzk" "EA-77j2ds_U" "aSXPTxafbPA" "EyOMCvFFcS0" "39o8pPLbtt0" "q_k5Nq4mIeA" "ZYiPnxEsYEU" "fi4013l_IhA" "B0ymGvBoebo" "Q0qpyf7LGZM" "v_DsIPqyFW4" "Y46BqNVsl-Q" "0A_gzNXWkQI" "C1Ei-p5b6zI" "TlzXEwIB_co" "YwxrAyZLd6k" "mS-Ivz74wFs" "UApyqOh90Wg" "0R2k1TEgQoA" "o_b3HciciLM" "vfx5r4p_fCA" "McVxUs7d7ok" "dPfWDozplLg" "pxOlne-ZWbI" "-n3hvlNb4ac" "zP6e8TdRSgI" "9DD05RpEYLo" "3z8Yi5i9M7M" "o1wGaPy4TuI" "vBfoQzpItIE" "CS624XPmlak" "V3K0L-J1Koo" "W-10SdTLAS8" "97wFth-uHVY" "uYvKvHzuHgw" "kPiGsrwdxuQ" "z_nXMoyPZgs" "3DtdUJvkLH8" "qIoe65FExPs" "A0FiMc7BOT0" "wPcrhBAxvFI" "mvbjhy11ECg" "6ltscHBw6e0" "EassoJkqvWc" "2DL703qra9k" "pheR5a608IA" "k_6qez59LAs" "sRnc7CpOBw8" "Nupt0QzHbcM" "g9xubmm3tgU" "gM4Rte2M9ow" "gQzQC42kNeQ" "bUBpHGJSaZI" "cYOyGDc9PK0" "2ROXVoXMnPA" "GvrqKKLeN2Q" "msTqHGYWN5Q" "6JrVO17DOj0" "RXL6huy4Ego" "5-CqFOBn_VY" "zv7raMBIpRM" "BEqh-Vw4EP4" "C9DOcfnmbxg" "Ros6UL4dz_A" "vrIlXPgejKo" "JTIXGdsM73M" "FR5FVvcE2aU" "CbnDY1ufZUg" "dkJ9Htuzc68" "BoHFPb2NYK4" "5Opj9QInLD0" "USJs5tbGXHU" "INVjoHge2qw" "PKBtmAU0caI" "Pk3Sj9bnFrY" "zS3OX7UUQQY" "cau74M1euRI" "83jnSulcoJI" "fdQ72fTORg8" "swAubWEvjLk" "X1UguLTT8kM" "dNlKp2J32gw" "WcUwCK7OYao" "YjJNyFPJLjs" "5oaMuB4qQDM" "4vWM0v0k8EQ" "D-nqfUwr9dA" "zO2h9wRn8qQ" "ZGDY_39VWM4" "mHLLclRQ10o" "lzvhuweIeV4" "entrx9jQ0Js" "oISKjPd2iRY" "JQ-KT0cQmik" "7yRzAFKviyk" "dpGYmYC3p0I" "17lecEVLYSA" "h_rGcJpd_3o" "NaKRIjDSCx4" "6Zkswv3DLkc" "ml7ZKNjthEU" "ctrSzbTQIKU" "oZX_GM9_HlE" "ZzlbkNsJvO8" "kHUw3JtqeJw" "Rfxx5pfglCc" "EYI-seIQMNE" "Y-_J_N-OlqI" "nDepQMIMh1w" "SihtdboIcmk" "GWm5u1ruDA0" "AyQ-WmXbzjk" "PSAkZJPMlao" "czUUifwhswg" "JcZgcV-rW3A" "H7hT1HaR9pw" "y9AUZT5QTqc" "-kZNcYmDp6g" "aJqkquMMfPk"; do
  funWithParam $i
done

rm -rf rclone.conf
