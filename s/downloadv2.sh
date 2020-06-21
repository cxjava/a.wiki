#!/bin/bash
set -e

getName() {

  videoUrl="$1"
  format="bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]"

  filename=$(youtube-dl "https://www.youtube.com/watch?v=$videoUrl" --get-filename -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s')

  echo "==$videoUrl==>:$filename"
}

for i in "h9kgnG7EiG0" "Wh4Jt92riGI" "fKy43DZ8NU8" "GkRt9woaGV8" "e_oMxWVcbk0" "CQQImhSVx1o" "EjLv0Fbfn_M" "u1sYaKlFrWc" "HDpna0IiHmA" "CjbC9wAErts" "5tCu81Ivpc4" "Rq-coOBsOgU" "lT2C3nk5EkI" "sHRWUTHUELA" "98AP1-eJX3Y" "6SZwShdOGlU" "2arNc0AaaM4" "unFi4BnFda0" "BI_0ROCsmCc" "3DBfEqTkvCE" "hCKm7y-npcM" "hMS02SgR6Is" "myRZ_pNB3B0" "FXqZ_W71Mbw" "qzfXqBi21-A" "q7ntpU-egbE" "Da9EG6F38Qs" "cEH1RpPh_l8" "pFaxYleUATc" "oTLZ4Essy8o" "Jwu0yNc0tXg" "_D2gsEY8f6w" "EL7LNGzL0cc" "BkANTp128rc" "MutkoAXJcnU" "eU4qSPbVtu4" "uhHmR7zlGbg" "yscr5dcwbic" "TVDVDfP79tg" "0DiKJZ4krO8" "rZgkDxbEXZs" "__Se7eA1SE8" "UksLudzbUdU" "vHQjvrFUdrE" "llQnOrvPo2k" "mwElEhIF8NY" "YQCZRQQ19E0" "DtFDan6_LFU" "gpn367VW75o" "uKF0OxIGWTs" "MxohtnbJDwM" "ctK6mNyVpHQ" "qbVo6EGpVH8" "xc2HkBH3PtM" "7b4CJsTRmMg" "Z8oWnCi_Vaw" "oS7zHMS-o1A" "GDQovUTdvyc" "odTEVFBWJ68" "6pqCWWJs6CU" "J4ST8F3_3kU" "kUgecAkXOB0" "9Y3e_agATB4" "G-Pq1XLNTlY" "kH8pBirqWF4" "AlupMaSfvWQ" "rAPg4QdnwCI" "K8Pax3y2YnM" "i7E1hL403Jo" "0Qww3JWkdGg" "Vyu23gNly5E" "vH_gHahUIMA" "cG4WXPO5agg" "zxA49vlyop0" "oMNoCylTnlA" "WzQaiGs8Bs4" "pMbg_SxC6uY" "0ElfdZfW8xc" "q1fjTVPz0h4" "LtZ9pB6cWuk" "hAP0e7XpG98" "TX-jjzzTkhk" "ihIVEO9maWI" "uXaifgOV_8U" "lvYdi432OjQ" "MGW7V88HxOY" "H7FUoV7R_w4" "DuV6uJbD8Is" "fhzRq7knmcg" "OQ7Ht6NV2ZM" "oO4Ju1Xi6x0" "e7M2Vo0GrAw" "LH3h9bNWQ6E" "rfG7dGlD9Pc" "4lcLvrYEbT8" "d450fEnnb-s" "KuLy3mePMnk" "r7rBvIAMljs" "I3cNsu92nHE" "bcshwUhRt_E" "rvirXBov-4M" "TSH8ChxUZM8" "YhXF2QXNbWk" "v6jvc3ukqL0" "oIYr10Nntbw" "mu6RrR4mIMQ" "hNAC-fVAyGM" "YqoeuV29Occ" "_Mhem1xH2aA" "1InSbLNhQAs" "5MMMOH29OzQ" "o7WRp-6lNAk" "O5t7yq7wmyE" "x72mFO4QCtw" "GMKsxTqQu5o" "Go9nXFVbFDM" "WMo6SrDmaGY" "xW14hQrjDdY" "J_pKNAldA8I"  ; do
  getName "$i" || :
done
