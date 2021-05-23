#!/bin/bash
set -e

helpFunction()
{
   echo ""
   echo "Usage: $0 -a parameterA"
   echo -e "\t-a Description of what is parameterA"
   exit 1 # Exit script after printing help
}

while getopts "a:" opt
do
   case "$opt" in
      a ) parameterA="$OPTARG" ;;
      ? ) helpFunction ;; # Print helpFunction in case parameter is non-existent
   esac
done

# Print helpFunction in case parameters are empty
if [ -z "$parameterA" ] 
then
   echo "Some or all of the parameters are empty";
   helpFunction
fi

# Begin script in case all parameters are correct
echo "$parameterA"


#RCLONE_DESTINATION="/Pinkfong"
RCLONE_DESTINATION="/Blippi"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
#RCLONE_DESTINATION="/Dave_and_Ava"
# RCLONE_DESTINATION="/EnglishSingsing"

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

  
  if [ -f "${filename}" ]; then
    echo "start Rclone"
#  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
    rclone -vv --config="/root/rclone.conf" copy "${filename}" "one:$RCLONE_DESTINATION" || :
    echo "finish Rclone"
  fi
  

  echo "start delete $filename"
  rm -rf "${filename}" || :
  echo "finish download $filename"

}

echo "Rclone config detected"
echo "[one]\n$RCLONE_CONFIG" >/root/rclone.conf
cat /root/rclone.conf
rclone -vv --config="/root/rclone.conf" ls "one:/baoyun"

# unable to download video data:
# error:  
# for i in "x4NQB3T-Yz8" "6q9rRDX5N-o" "zKXMaLP_T6I" "XM-1IFuvixc" "9d8KAr5qqLQ" "yxaCFBuBlGs" "87t2FZ9mheY" "Ve2Wc5DbLu4" "Ppf_F_CHJ1k" "AipCRL3fK18" "dS5QpK2skao" "WaLgPt8cRGk" "_-yreCiCMfE" "OKixkEe1qwQ" "CUBciV4iPzs" "DHfeMg71apI" "mAYbrYFZFRs" "QflmS8lD_BI" "V0v1ogEYXmo" "0i_ZBBEmxCk" "2KhavvYuk7M" "bli9ho0N80A" "HXLKclUoCHA" "ZTUh-yWayRU" "7f1bTMZMYBo" "8uDahpuiebE" "ONWWgxyvsHA" "Wm-VTZGS_44" "J7qNMnq8RXI" "rRvsHXGlO9U" "oiSmIqBYAj0" ; do
# for i in "qr4c2bahvic" "BpFoQlzd3Z4" "EOdPpojgPhg" "JpbnNpfeeOo" "8ty_IYSDE9s" "pJ7d_HKqqT8" "-Qb0sGzXlpY" "hMA7v-FF4Rs" "uDOD_UmBQdI" "QY93PvIEiaI" "LDfDlvvOIG4" "uotxqm5Nw0A" "Rr0REk_EYMs" "V01eiHqM84w" "QT7TPn9eYM8" "P1hHDm-3Syw" "XSkrTPaA1C0" "LyKccBRnK6c" "8NtGAMNjqJs" "0SVaGR7eH38" "hwpFjjzSvuw" "9oKlOUA44ns" "rSljb8xe1lg" ; do
# for i in "CxKN-Aab3U0" "A0ilLAQTYgk" "Enbvtr78mqo" "BStyfzA6ylQ" "_iOBJ6YWjrs" "G0YCJjQouJY" "astwv4c_iP0" "nPpwaKiHU2A" "9q2FUkXBc5M" "CCr3oLcTGVo" "il9RU0JnUqQ" "LLsqo5THFAE" "6yVayQVNKW8" "j1qC6HQf7Yc" "6psvHxZlyMg" "E2mQhr5V2xE" "90JY3qcg5UA" "ls1DzZ0ijyM" "IOOkW5MAMGQ" "8iH6OI2NrOA" "7XseVrmpkUU" "8_UiOKCKDIo" "jpQnKYXr1vo" "HAzuB77rwB0" "GInbFHmNrks" "Gh-XKNuvvC4" "Jz0bURg8nh4" "ZgFui3PmuZo" "NbhxIGqTapM" "XMBayu9OEpc" ; do


IFS=', ' read -r -a array <<< "$parameterA"

echo "${array[0]}"

for element in "${array[@]}"
do
    echo "$element"
    funWithParam "$element" || :
done

rm -rf rclone.conf
