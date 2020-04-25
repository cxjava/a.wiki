#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/Cocomelon"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/Art_for_Kids_Hub"

checkBaidu(){
  if [ ! -f /root/BaiduPCS-Go ]; then
    curl -sSL $(curl -sSL https://api.github.com/repos/cxjava/BaiduPCS-Go/releases | grep browser_download_url | grep 'linux_amd64' | head -n 1 | cut -d '"' -f 4) | zcat > /root/BaiduPCS-Go
    chmod +x /root/BaiduPCS-Go
  else
    echo "/root/BaiduPCS-Go already installed!!"
  fi
  echo "baidu pan config detected"
  echo "$PCS_CONFIG" > /root/pcs_config.json
}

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

#  echo "start baidu"
#  /root/BaiduPCS-Go upload "${filename}" "$RCLONE_DESTINATION"
#  echo "finish baidu"

  echo "start delete $filename"
  rm -rf "${filename}"

  echo "start delete $watermark_name"
  rm -rf "${watermark_name}"
  echo "finish download $filename"

}

#checkBaidu

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

for i in "y8a2OW0DPG4" "ziXqzFbhs4k" "8DXVOF4dWOM" "-ZNMP1GINzs" "so8WcBeRswQ" "2OOaoFrArnU" "Yb3k9Z58ITc" "JObsBVhpYk0" "DvuT0RTyK24" "gnZPBaWhiqo" "XREDfjNee3A" "NimD3J37y3I" "2cB9UlpUGYE" "70YB_W4NT_o" "4UL5BHTKSg4" "IjOdZ0Pm85s" "7bsV8nDsYW4" "emy_SBGqLLA" "lH3w8kmDmyc" "GdX7q_nk2Sk" "nQ7neIwFEvM" "CkQ2I8zsVyY" "1BEJkXrH9Fc" "7H1qs7q6o4o" "VqPTFozlSF8" "h03TN9yMDPw" "SIE-dFc3XWg" "SsNif_dNiUw" "_P-HdhzBEjo" "af2Eg2CPcZE" "a9PpVo6b7z0" "qIsM7qScR4U" "4ak75az8Ajs" "uzRNQNKIxbg" "mYO1niSVaeQ" "kuA-NCM5xL4" "nPeXQaBbN8E" "VD-ecJSUfZ0" "VG2JbUwWG4Y" "zmj1HAmwX-8" "P10p7ALXkcU" "P5COxrNDueE" "QHppP3p7rXE" "PIYWT6VkCKI" "zXi_3H2HU_c" "Wbk4gZz2weQ" "SfeekNjadnE" "GscJVHZY8N0" "B_tsuA2DloU" "qUZdvCiQ_Kw" "11tlNwOjmis" "Ov-DhrJy7ZI" "3tvnA1IkNAg" "gzGkSIN9prU" "7dNRfGGeIoo" "kYr2qGYZwvw" "qYNHPInzqko" "bWKtAl4L9JU" "PZJS2_pWMpE" "t_zhewrbHCs" "QJ01SAMlqDc" "4Ksf2Ke1sNo" "RIQDmnIJZv8" "qaI4psAJ58c" "O3Pffufl6dE" "35D0tpEPSvo" "VWWEUChKo6s" "bbLd9cB7AWo" "uiwOgoi3E_w" "a90Sbo7v89o" "NC_KIE8DbtE" "hMhL57VakEY" "yRNXfe9-aWo" "Q3J0RsbLNXQ" "JWCZ0VbfjMk" "oBrYj0ld4vM" "KEZp5_DgABA" "w_IINnpSjY8" "4t5WI5RF67Y" "PXkeOTmJF-s" "x5wQ_sL9SRc" "TdzO7QG9vIQ" "lhiP8b-4rbU" "9jgm2O0dSxo" "b-joNU9em1w" "-YfkVyAeZi0" "Mt_CIBlEGos" "xqkGPgtFHR4" "JrtPRQO9pu4" "DDXlxjNcaVY" "z3-Tm_aS3N0" "5h8NDskFLkU" "K1QcEGDbnjI" "1LSdLjKjOLE" "efyQz6KzZvU" "KJZWzpi8xrc" "4U1nR0MfxJc" "vo8HZ6cMsO4" "vaQygiCRFrk" "1I5m1GrR65I" "MGkyudNqcKQ" "FbzRlFoYe1g" "HL5GUuK49Ag" "3L12aLB5NHA" "QPwEZ8Vv2YQ" "B0qtuPenO1s" "UH2Sm0Wj3Dw" "yrMWikb3C1g" "RPnx_sahIcc" "71h8MZshGSs" "3YltYCrPZos" "NygXejdtDh8" "KwHF6mdYVzw" "RX_GCvz48O0" "xY3Z8acE8ew" "KBBFyKrQXwU" "ABEVNHqmbJ4" "lL33l9s63Ys" "NGf--TVrc4g" "ep58KNatLLI" "WdnOnpXZWCs" "fueDesccBuE" "iqjbSMeL4t8" "E2v6ofSmfW4" "sM4IF7ZaKxo" "LCUA25jz5P4" "w98l2EFR6dE" "JCJDMltiNDI" "fxVMqaViVaA" "Aak91VqbHN0" "Oq61TxejZ5g" "0mSBh2Dne0M" "u9DG2xxELdI" "4f0THooo3U4" "1vJVe5Byuv0" "vWpgBZ4dpZQ" "uaUnTxoF4hU" "qpCp4MlF-TA" "R5kh8tMq3jw" "v__eEYrMkBs" "Z75Hsp-2zaw" "UcWc_0Dt01c" "9FDuUd39NOI" "jbBbRjs_niM" "W-P8UvOwvrY" "Y2T_rIZ4Pho" "N9M__xdy8Mo" "SPaavnO8AsQ" "M7468R0P58A" "0eEkWvekQiE" "J5fLwC8ksM0" "TJmTHuuYx3k" "zS1KiLLYVBA" "TOTd78ZTDGE" "DQpfuUnR_BI" "YWTGTWnxR2k" "p6AC-4mNxhk" "rie7VlVetJs" "CezgTNwk1-s" "KTOwPz-zMWY" "yP8Qedl1gS0" "fsQVfQt0HOk" "vPwQ71gAxn4" "ZmDtb9KrPv0" "lmRg7nczO3E" "HvNdJ2RCReg" "90gr0W6LMr0" "RvgnuPL9x-s" "uGC0yFzgiQk" "HJkAI-Dhq50" "ljHGusbX7Bk" "VQTVrxj4l6o" "DruYNHN4FYY" "UlAgL5fWNOw" "JglDdu2MbkI" "uI05ZB78-vw" "oyh7S8H4r4Y" "4V1hnoy5MdA" "47ODQI0OSOA" "omvYF-o8f2w" "ohHYABXMqUQ" "BetC5kA_F80" "3gt_G1BjTD4" "dgfXt2_vwkw" "I-nLZ68-c3g" "i7ygKQunfmE" "Vtos9gw1HJI" "u-JopymXCt4" "WF8iaqRqI60" "r9ydiV6-pwg" "SrDTSB5bVS4" "WM4ys_PnrUY" "wV3N-wCRL2k" "MR5XSOdjKMA" "TXK4WyBm8kg" "1HEF8kuu7t0" "D_FMOyTwh9A" "GZ_7M2rWWcI" "ZzAm13KsBCc" "wTNJZEcHdPw" "YpTGUhFT8IA" "e_04ZrNroTo" "95EFNsXgRhQ" "8h_Km4X-zfc" "pUu0FWlMpgk" "m_GIcD3ZsFU" "WRVsOCh907o" "96fq4YmYjzQ" "32azU7x0YX0" "Wm4R8d0d8kU" "G443nXE6YDU" "65Ly3XJxdAQ" "v1rBxf4VgaA" "GVPB671FZ1k" "BG7oqAQsv-k" "Nnr3AsykMUQ" "aTrtKikAW6E" "oS8ILJISg9A" "GDMel6oO2fU" "jsAn9AKWK40" "-RSIIu0WWcM" "_Tr9Ncoo-yw" "8RxT1UBJfMk" "2E0hHjSwdW4" "T-naIcDBr7I" "aY_JqmBlsCE" "ARDf25lSzRk" "NfAmCePbWUk" "8qvHQIJ4Y3k" "03VAIrkmrD0" "OvEcyoMfuzs" "wSSlwtED2Yg" "7MSsOJ5-dM0" "fdPu-wvl3KE" "ANChOA4SyL0" "1BEBfraNoUc" "YzXi5HpgYGc" "Z3_hO999i2w" "R_Uo4FmsDjA" "O06dK2Lv9WM" "6mGPTKgNq3U" "n38kGst16sI" "E-KhPmgPmfo" "cghkM_ohBW4" "NJgVJ4fCoGY" "020g-0hhCAU" "9b4cm45cfJY" "ho08YLYDM88" "ygcN65SlLFg" "hqr46XZhtRg" "nAP3yilxmdY" "YbCqv2dY-QY" "tNLd7fc0UUI" "R-TqxvXfd2M" "zQCGxthVskw" "GnpHu4X1O-U" "kCka94jeGTk" "QA48wTGbU7A" "ybriwE8AMFU" "CJcMXaUvz9w" "AjBlobu-a7g" "smqcMRkokQ8" "1npcdKFvkZ4" "z935v1j_iR0" "_luu8-zAFtc" "m0VW5f8iezs" "AzNiaSVSbLU" "2hDKKZrVKm4" "Qz9SjKjxvcY" "qog4M6nyRpE" "NZkPYzIKZNc" "BUIrPFWQw0s" "oXAXvEmLWOk" "idXVyihXYdI" "D1LDPmYoYm4" "Sjwl23rk6Tg" "g6N5V6v50iA" "2s7cz6p7jew" "j4XZ8Oojt-w" "tuupYOx9dJ8" "WbqzhZTQXvM" "yQhg82lrkxo" "EIQFxXvswJg" "tzIpkluZ9Q4" "qO15g9tc0Fs" "lg1e_7l3d-8" "CZLhWpX3ki0" "bQGj3F5KTB8" "APilV51aKv8" "uCIsBFV87-U" "648YwplDogI" "JS6U9uWBMXU" "zN4-GPVaQMM" "0Cs6hc1xhvQ" "wGycgpYHav8" "37CR9l4sxnk" "nD_f5oEUGgg" "rlvYDwofuwQ" "PjDPIUCtxQ8" "fGou3MZGsl8" "8wC_9ArpbpQ" "oic8q54F78c" "P0XyhsoFiHQ" "eRR_F5V5dw8" "Iklq-itthJA" "Ub6UT8dV4fA" "e96kTezqN4s" "gCULPwCLQuM" "aNDA8c9nJXM" "dnKVQ1jHAAA" "fTckkClwlbA" "f2cRB8faeuw" "2yWwuB1Usu8" "2QeE0Wip0Ns" "fXv_mJhy9qw" "xEJceUPDhh4" "tYHCQ7EJ7Xk" "tOTNZN2wmlM" "igYLjhru3Zw" "h0JXaJeDZLY" "XXKpb19VlrI" "RPWvweIp6hM" "18T0PxN2SgY" "w0XdKJyKIz8" "6fLTVrWUtNU" "F6N5UVLZV_M" "gvmqTC7aduc" "WHKszRUyTpQ" "Hm14pyibQhQ" "PJFh1Ud6-f0" "AGYHTvSO2CM" "ovP0GIytdgI" "mZG9ciO1-PY" "dBY018GxHos" "yl9PI7B_WMg" "Jubzw3Cvw9M" "SCKx5WZquEk" "1ptpDamRHYc" "uZ0NIxekSds" "OEsSec3I86M" "I6L65dOKvZo" "lhNq84nd_dc" "uJI11ekrXy0" "EolxmatJKs8" "Ld2WAxZwVjY" "nfCAYBpXz2U" "72pm_Y6iUrM" "4NKvonsDQVw" "Y350KWvWVr8" "Hk5jnspeXfc" "ooIs55Powdk" "429IZaqHzzo" "BCBketJ6Ug8" "weGmwWJHvpE" "uOMaaCSHa5E" "AiXs0aimbVM" "aOZeJCNEV6M" "wm7R069crS0" "7Z_qo5ye7bM" "LTh-sDn3Fcs" "fYJjdg8_GeA" "VkRz0_DQG5E" "2bPvbQqPI44" "6wNrGGfCngc" "IzsL25ipyaw" "Whvx1XIyUYE" "C8XYwiSU8H4" "cEJRckzdNXg" "CzwywqoVjG4" "U1MlFikmaHg" "0io6t-fWY0Y" "zxIpJgqbeAk" "xgGLM_iJgFc" "pCEF3eVMcWA" "okq0ux8de70" "LWtonKSWzF0" "ocl4rsdJ30A" "rgw1O4cMGwU" "eRw9nNKQ434" "tFyHNc_vJEA" "MJOSoJNeu54" "R6NTwAGbdTA" "E6R58DCj3Vw" "q7gJqUjFEbI" "Hqez0mRpABo" "kqpFd6uuL9k" "kp1AiySnbIs" "MIE2OPEHYLE" "lWgdu_APQUk" "sP9yiM1htqQ" "6AFc5Bhcqv8" "Mx_DByoApBE" "-QIAvKjNgDY" "MaHWFODvtfU" "J9dp8iC4EYc" "SjVb4NYCP70" "NF-jnyNKLZ0" "Fn-ytrceDIY" "g2xT5UL2KhA" "IlnPvhorO5o" "BDRQdMufFL0" "le5OZCqvRIU" "eZ9hJbg43pY" "d603l1JVzgc" "Tz2-8J4dnrE" "Xpup3XqVbY0" "63_4A18uk-Y" "6ob4yKfaxZk" "3qmX09LV-yE" "V-2MTwPZxcA" "_gdakVO_ci0" "Mx6U2Z-i6ak" "eDpSgNVnisw" "9H5RSKK4x9I" "K7XQ1Rvcf7o" "KmSoTL5Nq1c" "926Cdsnychc" "6yUTuvrlQ2Y" "JM484um9Zkk" "ySsEEFep0ts" "NsUfjegJ2fw" "Zybh9cTZYWE" "I7JJvLw12gQ" "opsrJhuMCN0" "JOPNp_AMd64" "WrPd8zL9r8Y" "Vpp1E7SQLks" "dubGUIsiSZU" "U6D_cO3caEQ" "v_36Bez0T4c" "5uGiFu2dAeM" "XeHYVn4Gfko" "quNMOWH_8Ow" "UyNFg0Utx_M" "kNECnVTkam8" "vcDA0ZjTVIc" "Mn_-8TToNUI" "pb0LKINJtgY" "0OdIgJYrtyQ" "Z8D6wImU7N0" "sRqqfWX_mdk" "3DAzNa8uiPM" "RhBsETEB5Qc" "EtpSLMV51V4" "75ENi5QC-vM" "7v9uUE4B3fo" "mAE79M9lCbg" "_UR-l3QI2nE" "P5yr6ccPIGk" "53YI-5pzlME" "uwggEKBxpio" "d7klXv1KoBM" "y0txBum55Y0" "unEdkv4p5eM" "Ug2Of1sWhHQ" "r80nlMMGsZg" "IoCHarKoNfI" "ecoeQLLlXko" "eRUbLH04u7E" "tiMQWunL5Ro" "pVxyj147ZSw" "s9YxssKcPY0" "f2BgtpKDXiA" "lFy62mICqTs" "bv_M-8R-MVg" "FlwB_8EewyI" "TfH149mhpBo" "C4cyq7_gWc8" "o5iQCzuMZU0" "NfLXC3Yumq8" "WsBhHKfQLtQ" "Iw2K-Lafee4" "7f1uSclF6Ic" "ahcZlrxia0U" "H6pXkGdAt-8" "0E4BRu2oIhY" "2fDpeYlYlqo" "AgroeBJw4SM" "NG2fvs2Qf9c" "TeyI747sPcY" "TPzpkqsJuvE" "KzSPFH3TwiU" "7ducBGE9Uh0" "FyUQhsveGc0" "w-Rn1VW4qNg" "BpvibBdPQ8I" "D39Pd8casJo" "bdghjmnVZp8" "z8g1W47S1RI" "9nhwgUoY3gk" "PVh2-st5PwA" "KQVL2JbFeBU" "BNfhMo-TQt8" "W83xEdqTNBQ" "V0BQnCo_LV4" "Lt2VhRBHMmQ" "3Hl-wwJRVm8" "Lajl-vv99iA" "LcTe8YCD1FI" "6II8oDdIblQ" "PVxPg-5GEAQ" "MR-nLIz7C70" "s9yJJ4epBnY" "mrROGRX7_Fs" "uOBUgUqodW0" "Pdt_cJS2hCU" "sgx65Wzkepg" "RE0WIBalvyo" "-gCuCCOr6J4" "UxS8AimvbBI" "m1VqyuNaE98" "3Lm7K544CYQ" "kCYont9fE9A" "WSTcxQS15as" "dhkdCrkgmlw" "8v0U4z-ef_E" "sLSCpAKV-_4" "tVpgEiBcw7M" "7W6fEFixi5U" "cgC8BC1OINQ" "0fw3l1z9CUQ" "yfZ29cVaaVQ"; do
  funWithParam $i
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
