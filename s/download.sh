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

for i in "nQTNvaXcTxU" "VQFaQEXfr7Q" "DUNGbKw5l_Q" "Huo-DRbqRd0" "UB91GeRrwSU" "BhRbUKDQlzE" "7SnekDW2vMo" "ma3sQR-oa5Y" "rPKu1Pr5upE" "5wUKzQYnDXo" "4lVcgeOZQYc" "7sZtMTBXDdI" "Iy0o-puh1PM" "3NWUq6kCIn8" "YJjVZRr3_Z0" "rQuNuKxHw40" "SFZWT_zMWmY" "tOE1Wvply-A" "gij57or3yF4" "1Nk1rRGekuc" "5Jwjz1UVW8A" "I57ss0kjAKs" "D7iWyM4ss1o" "SB9fdsopllM" "FGx_JPwsaXQ" "unjeMECTy8M" "7qvik9_LAq4" "67qpbm3Gz7g" "e87Mu4kUj2A" "VQ-VRiEA04o" "VA4npkaiAV8" "0CeVIr8IFik" "bEtKlPyU6IA" "HBUP1gAMzvk" "P3LSOUrN9M8" "V7Eh600JwzM" "mSH0DfSeJ0c" "sqWCi-NW384" "prFxZJEv1kA" "j5QdKxCgdWQ" "BCDUWGN8sLU" "7H-NaOKrVNI" "xY17zgAYpEY" "atk03iVvITg" "bgPW8dvwI34" "Jj_FoPw8KoM" "Q9SSI9r5zw0" "9lOv9hjMfiE" "IVJW3y_QVcs" "Em3gLBrGz7M" "fbLx5CY4wdA" "GVjQkJWMTxQ" "W3XEFzfb3uI" "ExMYQVFg7As" "paRn_lbUb7E" "cSQ1zjDriOw" "BRHEgVB1pLQ" "dnYNLbryGJI" "1OaCflZh0Yw" "aN2UefxkvC4" "G5HXYkYNXn8" "cyBxrcr3yTY" "GcH3voFlCsg" "D2E88kj9sx4" "4q92Kz-tKRk" "ZLDG7fvnTcU" "S_UVNIW4uyU" "2fGLoysOQi8" "4ChGwbztArI" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
