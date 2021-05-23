#!/bin/bash
set -e

helpFunction()
{
   echo ""
   echo "Usage: $0 -a parameterA -b parameterB"
   echo -e "\t-a Description of what is parameterA"
   echo -e "\t-b Description of what is parameterB"
   exit 1 # Exit script after printing help
}

while getopts "a:b:" opt
do
   case "$opt" in
      a ) parameterA="$OPTARG" ;;
      b ) parameterB="$OPTARG" ;;
      ? ) helpFunction ;; # Print helpFunction in case parameter is non-existent
   esac
done

# Print helpFunction in case parameters are empty
if [ -z "$parameterA" ] || [ -z "$parameterB" ]
then
   echo "Some or all of the parameters are empty";
   helpFunction
fi

# Begin script in case all parameters are correct
echo "$parameterA"
echo "$parameterB"

#RCLONE_DESTINATION="/Pinkfong"
RCLONE_DESTINATION="/$parameterB"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
#RCLONE_DESTINATION="/Dave_and_Ava"
# RCLONE_DESTINATION="/EnglishSingsing"

youtube-dl -U
curl https://rclone.org/install.sh | bash || :

youtube-dl --version
rclone version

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
echo "[one]$RCLONE_CONFIG" >/root/rclone.conf
cat /root/rclone.conf
rclone -vv --config="/root/rclone.conf" ls "one:/baoyun"

# unable to download video data:
# error:  

IFS=', ' read -r -a array <<< "$parameterA"

echo "${array[0]}"

for element in "${array[@]}"
do
    echo "$element"
    funWithParam "$element" || :
done

rm -rf rclone.conf
