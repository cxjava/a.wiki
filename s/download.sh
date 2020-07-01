#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
#RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
RCLONE_DESTINATION="/ItsReadingTime"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"

  youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames || :
  echo "finish download $filename"

#  ff "$filename"

  echo "start Rclone"
  if [ -f "${filename}" ]; then
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
    rclone -vv --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION" || :
  fi
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}" || :
  echo "finish download $filename"

}

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

for i in "ET8cKk4ZiJE" "dcBDWQq3Mug" "TAoutRVGGMw" "bUjLznH4rxQ" "Z35TbquMmSg" "IFqZDtwi3GE" "eywqq2Neaa4" "JaMVSBsksoc" "uf2ugZRHtsM" "-NSigfcz3OU" "kIhnFjskX8w" "0LTg6C4hTiE" "p-hB-dza_Ns" "4R6-FUJavQc" "pEZX3z0cJVk" "nFcY--qPD8E" "n3kYX_hAqm4" "bD23ABEBF1U" "nYk52EB9EUE" "Jw-OcShyXqw" "S1HL0luCJko" "gvZcwpykBSs" "zcHL2-dQ_ys" "YiQMFzVVWXs" "eHEYFUaPZvc" "kmqx5nn7vi0" "j2Z0-ML4wKM" "NIdW0n4ehc8" "K-zYEB4077M" "3W8NUZwRajk" "bKNe0GriuL8" "5xcwF2IyuC4" "jjzSqo1hlgQ" "ZY-ibxdQ2DI" "dHXumFMMW5o" "w7XDZ39na94" "gXIyglQzh5Q" "zTp_8VBUBZE" "v4I_rpQWlco" "_0Zn8MAo6fc" "8dzIqA--Nb4" "xSRVVjYHJHs" "V2YhxGKTz48" "BPGRKCmf7bk" "TPZvPkzpSZ8" "nay_JnF7rBs" "YdRaTKagYTA" "YpXQ-41SAYo" "I43Xtcows-U" "HKtCJGs3j0g" "r8gaOJextl4" "Qy7Xg7glerg" "1hAhlfojQBQ" "4BXMLAY5JBE" "Qd4W6CVkiX4" "9yYFUL1Iyvg" "7i-WsYWLLFk" "_kFTl0-ngeU" "0H1eS7omRbo" "NRGacZ9Q-b0" "n_eack2wH_o" "hmxX5735E_M" "bIL5Avik6DU" "BDO5BbfBMxM" "xt-SsSabUbs" "D3TeK9Z1E-8" "Sv7ZF4iqhPU" "zhi-RXEKwso" "7juR-4Z_b_U" "SPldOyck1xQ" "aQQDeVem1JQ" "DDfTRQZEMRk" "aSfwoU-lFYA" "bQkT9mvIY5I" "0Ig_mDkgQC0" "TMESCAPX0yg" "sduJNJwnsQ8" "TuaGRSm_uas" "07tPqmWefRE" "JyPqxZMcT_4" "azHgUAEDGug" "ccD5JUyBP-8" "FIv9vsWyR8o" "wk0_hiy5qgw" "ZS5fx-yNe3g" "UTBIURIXjvk" "5pLXec3aJuU" "6qWAbS-8okI" "Dh8kvsk3xEM" "C6J_HGhnBl0" "6jlT0udhywg" "bLSqbJzB8MI" "kvYhZH7LzDw" "WhiIywoy4Eg" "FSNPloofj2A" "wPZ0903XxdA" "tvX_63mCvqM" "0P92BfMElkM" "bD1zjP3rKsE" "s7jyA0t_kag" "7UPrnInCmZY" "YOFSmS3XItE" "Gpt3cdbpaj8" "Xv_OrszrjKg" "1Ve6L1T8gH0" "BV7yA2Vk7t8" "I8O2T4kho4w" "2G4dHqyP6W8" "0DU8G9NgF3Q" "xaRjWgyaFxg" "rQFBij6pBTI" "OrsxMwPo1QI" "g4BbhXeRIus" "mQuzeY-EfMM" "lW8p_0Z88Bw" "-5O045MAzp4" "eL30Pdrne9c" "sC6OQe0LEYk" "vdlo0BqZ0SA" "a3jZg4H2HQg" "y4DaeItXFpA" "FTQ8kZSRtbY" "P4qsWxdvhg4" "-MbpS-RB7b4" "JQBMemZJ8go" "Y5jTZXTZNog" "amiOhSzPbHQ" "B0GN_GevEBE" "oEClgt1GJYE" "chZPEbDRdQc" "EXS-JQumsG8" "d9j9E3PoxO4" "CmEQDOSdG_M" "ivgze_2QW3I" "nQTNvaXcTxU" "VQFaQEXfr7Q" "DUNGbKw5l_Q" "Huo-DRbqRd0" "UB91GeRrwSU" "BhRbUKDQlzE" "7SnekDW2vMo" "ma3sQR-oa5Y" "rPKu1Pr5upE" "5wUKzQYnDXo" "4lVcgeOZQYc" "7sZtMTBXDdI" "Iy0o-puh1PM" "3NWUq6kCIn8" "YJjVZRr3_Z0" "rQuNuKxHw40" "SFZWT_zMWmY" "tOE1Wvply-A" "gij57or3yF4" "1Nk1rRGekuc" "5Jwjz1UVW8A" "I57ss0kjAKs" "D7iWyM4ss1o" "SB9fdsopllM" "FGx_JPwsaXQ" "unjeMECTy8M" "7qvik9_LAq4" "67qpbm3Gz7g" "e87Mu4kUj2A" "VQ-VRiEA04o" "VA4npkaiAV8" "0CeVIr8IFik" "bEtKlPyU6IA" "HBUP1gAMzvk" "P3LSOUrN9M8" "V7Eh600JwzM" "mSH0DfSeJ0c" "sqWCi-NW384" "prFxZJEv1kA" "j5QdKxCgdWQ" "BCDUWGN8sLU" "7H-NaOKrVNI" "xY17zgAYpEY" "atk03iVvITg" "bgPW8dvwI34" "Jj_FoPw8KoM" "Q9SSI9r5zw0" "9lOv9hjMfiE" "IVJW3y_QVcs" "Em3gLBrGz7M" "fbLx5CY4wdA" "GVjQkJWMTxQ" "W3XEFzfb3uI" "ExMYQVFg7As" "paRn_lbUb7E" "cSQ1zjDriOw" "BRHEgVB1pLQ" "dnYNLbryGJI" "1OaCflZh0Yw" "aN2UefxkvC4" "G5HXYkYNXn8" "cyBxrcr3yTY" "GcH3voFlCsg" "D2E88kj9sx4" "4q92Kz-tKRk" "ZLDG7fvnTcU" "S_UVNIW4uyU" "2fGLoysOQi8" "4ChGwbztArI" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
