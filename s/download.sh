#!/bin/bash
set -e

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
#RCLONE_DESTINATION="/Pinkfong"
#RCLONE_DESTINATION="/Blippi"
RCLONE_DESTINATION="/JunyTony"
#RCLONE_DESTINATION="/Blippi_Toys"
#RCLONE_DESTINATION="/BarefootBooks"
#RCLONE_DESTINATION="/ItsReadingTime"
#RCLONE_DESTINATION="/Dave_and_Ava"
#RCLONE_DESTINATION="/EnglishSingsing/Dialogue1"

youtube-dl -U

funWithParam() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' --restrict-filenames || :)

  echo $filename

  echo "start download $filename"
  subtitles=$(youtube-dl --list-subs "https://www.youtube.com/watch?v=$videoUrl" | tail -1 | awk -F ' ' '{print $1}')
  if [ "$subtitles" != "en" ] && [ "$subtitles" != "en-US" ] && [ "$subtitles" != "en-us" ]; then
    echo "No subtitles  ==>${subtitles}"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 || :
  else
    echo "==subtitle is ==>${subtitles}"
    youtube-dl "https://www.youtube.com/watch?v=$videoUrl" -f "${format}" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang "${subtitles}" --embed-subs || :
    echo "merged subtitles!!"
  fi
  echo "finish download $filename"

#  ff "$filename"

  echo "start Rclone"
  if [ -f "${filename}" ]; then
    rclone -vv --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION" || :
  fi
  echo "finish Rclone"

  echo "start delete $filename"
  rm -rf "${filename}" || :
  echo "finish download $filename"

}

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf

for i in "Tur0-wUR1KQ" "zDuYoPYgp4o" "Czc1-5RuG1E" "c2H1jIzy984" "OLkVZzkAA7Q" "XINl8YvzxMc" "qqVzUn_T1P8" "1CjF_aGmtUA" "pqbzknuGiHo" "XIQjd4NiuBw" "X94FfbgddkU" "BNq9Et_9iU8" "PXVV3W_SOBk" "TkIrZPYiuAY" "SuwDbPctT6k" "8-2HUO2yxHc" "lCi2OXRXHUE" "MNTg9P7xUpU" "CCYCfl4T1bc" "IVX6_LCvcjs" "1efUzjBMlHs" "n7fFeWvLI-A" "xFkJEMeNBp8" "gBUnOU3LUU4" "ibHZ2zCwv1E" "Wu48V0PNAWs" "73-NIcR7xHE" "YPmFcEBlyiQ" "qluqVSHtH50" "Fut7OpIEu5w" "-FoGK3540H8" "PMUb-0edf9g" "c0v7YjzjEbk" "lh_ebSamNIg" "ztzI9kmh3co" "BrHbvgNbRpQ" "Co_jiEtVGik" "JdIAihT29gA" "8qT63pPDwqA" "uiWTQbSeuT8" "2_V3tZJEEes" "VDhafj1Vefw" "aLJinuYIZLY" "FjgRqkpmRss" "NinHVsoQLYY" "OstI7RJ2A7w" "JgEyEpdJ5xs" "6r25dMrVj-M" "O2KrqsUirP0" "NZluvulyXRA" "oU02hnf1Wgk" "-FfLkVTAFBg" "YTRjBaP1tXE" "xms7ygczjBM" "JsozYmaVMCk" "kQsvMEXdRnA" "-Xx3rxMzv7w" "c2o3iHgBHgg" "r6Ky8BjP4DA" "PM9O-KCw-eQ" "b_O96c-206Y" "e1VTXDHnul4" "rOkkZjG648E" "A5vrHU7-M_M" "qUDmqGtwQNg" "eKro4VFhuJ4" "mbohlAGRSqw" "UxYEg5PAlcY" "5TopjDfE5KE" "mp9JkjZchKg" "vsqd62nNDO8" "jJUbCAYO1Lk" "QQcCM2ed53Y" "gSzm60KP0oM" "fXvQlGBCTSs" "FjTbmCww-yQ" "okfH8Aix55A" "F_F8vTUApHk" "SDo0YL5_wgg" "m1xwuPkeyG0" "adYgYhsAWQA" "Ko8xuTOVfHA" "_Os8Q_zO53U" "N9wnMgOshFg" "bwO3B0qQ8L0" "urCW3kdQLMc" "ODsirjqEuzQ" "wPrrfHrlDho" "NTAVXlt5nQw" "pkGg35E3oDw" "ELqZvQBZUY8" "tX_T3_nQPQ4" "XKb1bQeKWeI" "fIaJXM1KWME" "wrO6ZrB8sY8" "WlSTC6R95mU" "rZYzbMeLHXg" "-qP60QogjqU" "KAPCzzPF7UA" "ylrQ0uykQ34" "fHiKhodpAzU" "KipLcx6eLLY" "wu6uNKMrV4Y" "HihJm5bGvCc" "Q7ZoAFrc9QM" "TIK3QJrdipw" "jwDtrRrEZX0" "oqBg8Vvvleg" "_wt3BetQVh0" "UWTL_ah9zrE" "Yt3jYBJ61pg" "Pq8KhHlM-S0" "MvYSKwQlPXQ" "hIg9Oxooh0c" "-ykHJnWxli4" "GIP-DL0zOyY" "qEoEXKa-P-c" "hzjTVQl27X0" "bbgb5CHetGM" "0bA0sXx0E5c" "6oIh5XexNVM" "B5TDyq7ssTQ" "SROTh9bX5nI" "RTaTKscRfek" "I9a6daDAXEw" "B2z1lgA8tg8" "7_ZFlCJOaMk" "472AnCrHYVs" "S6rvrV6zb3E" "5wfcx6RDtvQ" "gqAUBwcFdag" "w6NQ-ZBTd5I" "g_l3CrZ6ZjY" "afMuLjlg7Gs" "HweplRGYgGE" "agmnAIPpi7w" "594ZtevLcmk" "wcI3hP8fAVg" "fGdQXO-W2Eo" "aZ6qzstOtH0" "W5DmxEg1F9g" "ZJ51CLeZJms" "x0lTPl2Uhow" "HayM3ZZYsp8" "6z60kTElfuQ" "ykPBqmARLSw" "IA5-xmuD8bM" "A1_HiWHsjSw" "ot3eT187MKA" "5HMjO6WJ44M" "oE-iao4GUb4" "v1r9eCwlWH4" "1KjdeCM8Cp4" "GjuT8r2Cu5E" "R6IGMfaEkGw" "jkbb7aoYqTU" "3QErXgYfXlA" "EMuAguaNT1E" "1dx0anS_k44" "1tLwtDQJMF4" "cNGarPMw2J4" "8EETrciH_rI" "nlrnHOZ4sag" "2jWe5IbZ4Wg" "EOKJ5quzgB0" "CEkU7Ctq3Qk" "jLCU_uwJo_8" "uc_n-iMmEro" "YU7egKxpJOY" "1jts5HMpKkU" "EWLAtqTyYLs" "19BW_CmaIBk" "4BG1Ba7dXPI" "3810HOlr8mA" "fDwyr0ExNGk" "xsb0blEs45Y" "1bU3206tlbw" "9ph1Mjp4Bms" "6n5L8Ef7vUo" "o9e3eP7uA4A" "c2K1izu699c" "CemF7iEEICk" "TzQIR3kgRf0" "UuAlqKscfng" "_fCIyu9ZWlI" "B2VR-9q1Ia8" "qPppUtsbtyM" "UwQa8xTneU0" "NVzFIRUBNEY" "OV2rvqrdWUU" "zQe3s1ZQJco" "azuNEmwI0MQ" "4I4bcDYhNsc" "lrpu_7zZPY8" "CvFCp2wR70s" "n021u996Gnw" "fC-nN9UiOEg" "RqbvnXWAN3M" "OB3Nnxr0pHA" "P40cIlSq4r0" "uz4rO8H8Dqo" "-C7QBPkUsik" "QTtbrVbKJHc" "noRah_VDVGE" "hQ6BzA5TEIY" "lQzptLHy3os" "D5LUKW8G80c" "tMXFb0G1UO0" "YLtlF3sukao" "hTntMwQor7g" "log23sExA_o" "geoSm8ekl7E" "PMvJJB3yd1Y" "pcsYfbeSKss" "bjRTtOlJDbY" "KYFvaCQ7lIY" "28NRyfE2dF0" "PcOL1MPQ3Ds" "6RxHy7PiyQ0" "NkeWrKmw1Rg" "JGg58PESAqw" "IdoMrVqMUyY" "Q8Qa5tsJjcY" "gQdWJRTMkw0" "nNt4R-EI6b4" "4_AkrfT5sfU" "c6Pusffuwis" "_XW0AakfCC4" "VPMKYxUawsQ" "hEtAgYqAuiY" "y1qWOlHEwsw" "Pz6BZ64EfzQ" "ze3L6ymQ0H8" "aV2rpUI33jw" "ENlxBW3Gtdo" "iaWxrRIapOM" "jUKLX-uYBBk" "Vie798AfRTc" "Ogsas0S8i1g" "E4g6uWzDSeo" "TgHuSbVtfgM" "_iVvtH8BN98" "TIXXh5rGjmU" "9norM0dC2SY" "Y97h-XIKVnc" "-OngsiQJRv4" "_KOJaBGoOvc" "PPUdanKDh2E" "1q7coZjoIhk" "eVNfUDmeBgw" "qS6mXHBasgo" "CWlXnLlyXpY" "OkKRx7D88mo" "sbBbnjN6I7U" "SBYN4JTjZb4" "aAIHMRzQyDo" "zZz7w5wQEWQ" "XsKburbwT7Q" "zzVL5JyhVcg" "MIOxRtzR9vY" "eaZSbyT09kY" "f5rvggXoEC8" "5K_dRAcvaWQ" "Eoih4ieays8" "doqmaNzLApI" "qOJCk8CFQ9Q" "9KeeoP8eBkg" "W14okp7mCyM" "DOcmoydw_V4" "EiB2OoJgB2M" "O5fdFbneY_U" "7dd5nkxTLwQ" "O8mNDeG3SnM" "cMOC1i4_qQk" "0R3YKBxWTmw" "WEqVFdC73a4" "IM3K05CDRRk" "dpsMwLT2uWE" "EMIJE4sqKyk" "qV0rFO-OW0U" "mAhW1MHmTTs" "WoUfnlb8vIE" "HOpxP_UwoCM" "ofTmBPj4uro" "EEBi200gcRk" "mSBJoRegyjg" "m-MJYx7Zo4M" "HCv-jL9p7ew" "dUVo-fEduwU" "JrvmuNJE0B4" "BHn1uVmj4bw" "ZZ9y9ROsUVE" "OD8nsKdlKkY" "pC7IAyAXrMs" "Wd9fGMQGlYg" "pckDSfqG7yk" "ZukbyGrBrWg" "-HJ45BAkHbE" "3i0kCtEXfXQ" "Vy_-LUzJJMg" "0xCpwiDWpew" "0Ig6hDcrEso" "azlVGEDrgds" "POQf5MeSH9E" "ZIHtbFmUWMk" "b8b8Kl9-TnI" "PXZQsvP3v1E" "0EqARtXM2vQ" "9GtIv-TFVkA" "kE0InPUjInI" "iOSqt37-6aM" "qdiVaBPSwa8" "S63msLYXa9g" "hU6YQf6VutM" "xbQvreKeV2A" "rov5t-aggeQ" "nfquwFBWPXI" "JpY6daK1qO8" "HQ3KYqgw61E" ; do
  funWithParam "$i" || :
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
