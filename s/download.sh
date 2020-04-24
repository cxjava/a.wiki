#!/bin/bash

watermark="/root/watermark.jpg"
textFile="/root/text.txt"
fontFile="/root/simhei.ttf"
RCLONE_DESTINATION="/BabyBus"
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

#  echo "start Rclone"
##  rclone -v --config="rclone.conf" copy "${watermark_name}" "DRIVE:$RCLONE_DESTINATION"
#  rclone -v --config="rclone.conf" copy "${filename}" "DRIVE:$RCLONE_DESTINATION"
#  echo "finish Rclone"

  echo "start baidu"
  /root/BaiduPCS-Go upload "${filename}" "$RCLONE_DESTINATION"
  echo "finish baidu"

  echo "start delete $filename"
  rm -rf "${filename}"

  echo "start delete $watermark_name"
  rm -rf "${watermark_name}"
  echo "finish download $filename"

}

checkBaidu

echo "Rclone config detected"
echo "[DRIVE]\n$RCLONE_CONFIG" >rclone.conf


# Blippi all 160
for i in "ZcU6qDgXaeo" "nmkNfZE4s6I" "jjtpVNLAblQ" "zN8DUInXKpI" "bgXTXve1n9A" "nKCKlHT8mJ0" "ATZweE8-p1g" "EJh_lovJVhs" "J8rv6hqQ95k" "eUux92vkSHk" "TBofMzNcpYo" "6DI1Hyk-1OE" "QghwlEBIFDU" "ScXcExYmO74" "-DuoaDu9V5Q" "CzafjY4dBhM" "7gM3_z_p90I" "WaaH83y6jVE" "NrIUT3NEjh4" "FoNAcTMdyxw" "L0fjx4D14RQ" "xbK1etBMqH4" "aOxchPvLqJU" "vtT5PVat2is" "qtpzLbtoWuA" "a2MPGP8zz4A" "X3QYkzJBq6k" "vDoDVXQHam4" "uP6YTi_0eWo" "Aymk5H8uux0" "-eINIbPeuiM" "KvLg7VgueKw" "bZ1mugLwa2s" "fphrx6lEUao" "AorAo0JRm7A" "Mym5nE49rkM" "UCiVV1zVMdU" "dRaTU6vqHn8" "m9-JiKsoAJ8" "8mVeXhXGTPs" "hEs7jejd3hQ" "ocjiS2xoS5M" "WmbsGCEqz8E" "0-Ahe4BgkHs" "aSTJc2DVONM" "ydTgIGVOB1I" "YKqW9JgpRLE" "Zyjm7EsbKIM" "zmK1YRR3C4A" "WkPPDqPO_ck" "B330vzdfUVM" "Mec4efXGvZ0" "cmV4RCZOkD8" "kHSexycvHQA" "h0OOnD-jjsc" "9DCvAT9FV44" "qcwDQvlJhew" "w-RjX9NiQGs" "V_wWwjrR4UY" "lRT0-809zkI" "YHL5KCpMrm4" "BrPiXz6QVEQ" "8X0RCbmo-uU" "l7NJXv-_FoY" "bUW2uXv_9S8" "60WRAQyXJ0c" "G94NlAbG2B4" "_s3wKpHu3VY" "SbTYMDrqs80" "IElCn22-S_c" "UY_ZBQOn8NI" "HWbfZStkUOM" "mxKmCo_3qN8" "exfKsNpPl2o" "SHLcnjFv7Jg" "ZTy2JEmSgZM" "E-TfaGEkOVI" "QSMLt8HwUck" "fLdOCsBt6Mo" "auIdpkWwIk4" "QATsEBz8ieE" "XjNYIRV2UfI" "Z11ZXOxnWcc" "iIHXuRuy07M" "NkawSe7IJPA" "rNssLOPWTrU" "wZKCfrQ_PsE" "_snkUeRGQ-s" "s4bt1uRA5Nc" "Ju0fRcUdE3Y" "_YSif8Y8gwM" "aCq-5gROWSQ" "1Gwz1kEFLl4" "sK-XWIyYYCQ" "V4Pg8EmlaG8" "156QG6LDlIY" "ovfTjnefO68" "gFvrosCGPc8" "PIGyP11C6w0" "sxy6XDAvBQ0" "bxN_5orWqrI" "RvvAhGZBCe4" "XDHP55K0-HE" "-oOENapdjpY" "hoP8-lBCOCA" "4C0g_8svJKk" "CCq9ceqMWTQ" "uNH-_VTM04U" "ejwyeyTf9Us" "2gDMb7MdOCc" "LtOl8VRo-qc" "GcY34IdNpoI" "yC1Cqq54ghA" "oqPVxJB0to4" "sAy1AUATCpQ" "faThkuBBEYI" "gu868-vP0zQ" "a1DX0SWWAv0" "wse4-reCl_o" "RP3WDiOfMeY" "U76Y173IqhI" "R4FMrHHnIJ0" "N9H4ArbkB3E" "B4GFpEqIZlA" "T51TLz52BJs" "agPR4S8PAYY" "-r7m-uNLdhI" "wyWKSGSqB9M" "5vvnzNZB5iQ" "QGdHqP0xuzY" "yCiFegjy8Wc" "6lvfKxFNcOQ" "-YE8SWGSgoM" "ftTmyFIyEYU" "rPNsti1Hejs" "x_HhEsGkTGU" "p1gKUBjno3Y" "yBB8fljmYwk" "TUWsiwguOCM" "Nn7pfFa46FI" "uQ78mBsQmSA" "eK2rZVbVS48" "oO7uCkAH-18" "PN9V7N2ga0o" "U4Fs-ozQZwg" "cObusFKTr3k" "E90DyWHlLos" "h4Y2aWO8dXM" "-PDJXlasLfU" "iN_nLN1DYz0" "ZgsPPl4E_Y0" "IEOvYj-28Q8" "uugwh28erX4" "iD_BbaRGLdE" "H93U9hNgbqg" "g5I8Cp-T6I8" "WjpWK0Ulnm0" "5ST1O-Rsg1U" "FyCtMNOSbsI" "oERMLqJ_hWI" "DY8HRqLzS34" "egEvE4_DGFQ" "sA0hrqW9vf8" "m1qMenPe-eI" "7MSDl24-irg" "_aka2XutWRI" "8DSePQXpoLI" "qpX4bTTO95M" "bTBgWf7oE4A" "UCgYzRYe6EY" "mYM4f1jhs04" "i971GeDU_Lk" "PpuNz1l64IY" "JjURZn8Ta_o" "hjdIzn1Tjvw" "JTwfJPyx0Gg" "vV5Px5vMALs" "IFsXxVHkJCY" "JzO8egqCyDk" "INhuerERGeU" "k4f88GcKD_E" "m4onSDU0_nY" "uVSLzVrpm-o" "kkWAsYctcps" "Aff5HWoGwLc" "umhNRP-srW4" "Zr0g-UcaVKA" "aE_PsQFzUMY" "163YHHtIpVg" "rDRIMhmgV8g" "UVtWn9cFQ54" "2alDg_8tvDM" "QBE86cCTOpE" "4Q2oEPNC-OM" "fLRJ5AYeZ5Q" "iq8fsuKhASU" "GglQCH0BCIE" "gDkcoDzNu0s" "6b92neaI0m4" "Wgwcshvv_5U" "irX42DALlfU" "po-kWAtmdb4" "dEB3ZivA0lI" "6YE4JDAm85o" "slPK5SO3M4s" "IEC7Hyr2kQ0" "XdWFci-JUCo" "sHxTuT8fwl0" "mbQPEw-RecU" "b_aNTln-aTY" "tak6UPeSXrA" "LwiJXA7_ak8" "LnM5kuTOUmY" "f2nYKvWafC4" "Ih9U11PktyM" "GQSW9xWVaIE" "Pzdjdvv-LvU" "pNJun41AYUQ" "NnpgJAESvsc" "KO4Atc9CUnk" "VIh5rSmzFTY" "NPsl2SBSvA8" "8INtTBU7QWA" "2S7sIli6nsk" "GbCw7ADphkk" "Mnj2k8wVdbU" "x9bHBaLhBIk" "qAJY_KIBwwg" "q1baIV-Cd-E" "cDd9e5Ej_DI" "73ipPjfDIIA" "J20FU_KSvoY" "lwRa3Dhpaw0" "S7hzUCrIzAs" "YlTUhbtnjYQ" "byrCGHP4lcA" "xvmCgSDExww" "7-yVZ5QUqs4" "18S-KybSw8M" "AzI2kRCRxIw" "srVvTZZBrJI" "SmWeJlQJ9sE" "UsYOtDO3_ZE" "ZdDd8I4kZUI" "lk8XVUOdm4o" "4whufHcGlZg" "urUyE0i1LIU" "_JVnfCHG64Q" "JKSWPyKn4p0" "8SU9JG8mNYo" "sWRajLZh36c" "xRZkbvn2ezY" "i8fO8znyCqg" "emC-4nuzKNM" "UejhMkYqRDI" "JnugEyAoAH0" "sQ3C6CtXgMk" "6xQYLtxhTNc" "uQ5MB1-0i2A" "G_MYKVyoP5o" "PeVqz4Cn8qw" "UeQEspO6Fy4" "c_YJ8ToEcTQ" "O6K93q6EjQ8"; do
  funWithParam $i
done

rm -rf rclone.conf
rm -rf /root/pcs_config.json
