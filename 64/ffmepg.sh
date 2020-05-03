ffmpeg -i a.mp4 -vcodec copy -acodec copy 1.ts
ffmpeg -i ab.mp4 -vcodec copy -acodec copy 2.ts
ffmpeg -i "concat:1.ts|2.ts" -c copy output33.mp4

ffmpeg -i "concat:input1.mpg|input2.mpg|input3.mpg" -c copy output.mpg



ffmpeg -i 111.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts
ffmpeg -i c.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts
ffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_ts2.mp4

#!/bin/bash

ff() {
	video="$1"
	dir=$(pwd -P)

	width=$(ffprobe -i "$video" -show_streams -v quiet | sed -n 's/width=//p' | head -n 1)
	height=$(ffprobe -i "$video" -show_streams -v quiet | sed -n 's/height=//p'| head -n 1)
	echo "分辨率是：${width}*${height}"

	if [ -f "${dir}/${width}_${height}.ts" ]; then
		echo "生成分辨率：${width}*${height} ts中...."
		# ffmpeg -i input.mkv -c:a copy -s 1280x720 output.mkv
		# ffmpeg -i 1080.mp4 -vf "scale=${width}:${height}" -pix_fmt yuv420p -vcodec copy -acodec copy "${dir}/${width}_${height}.mp4"
		ffmpeg -i 1080.mp4 -c:a copy -s "${width}x${height}" -pix_fmt yuv420p "${dir}/${width}_${height}.mp4"
		ffmpeg -i "${dir}/${width}_${height}.mp4" -vcodec copy -acodec copy -vbsf h264_mp4toannexb "${dir}/${width}_${height}.ts"
	fi


	ffmpeg -i "$video" -vcodec copy -acodec copy -vbsf h264_mp4toannexb "${video}.ts"
	ffmpeg -i "concat:${video}.ts|${width}_${height}.ts" -acodec copy -vcodec copy -absf aac_adtstoasc "${video}_${width}_${height}.mp4"
	rm "${video}.ts"
}


ff "$1"


ffmpeg -i 1280_720.ts -video_track_timescale 30000 1280_720_fixed.ts

ffmpeg -i "concat:a.mp4|ab.mp4" -acodec copy -vcodec copy -absf aac_adtstoasc output_concat.mp4


ffmpeg -i 1.mp4 -sameq 1.mpg
  ffmpeg -i ab.mp4 -sameq 2.mpg
  cat 1.mpg 2.mpg | ffmpeg -f mpeg -i - -sameq -vcodec mpeg4 output23.mp4


ffmpeg -i "concat:a.mp4|ab.mp4" -c copy output8.mp4


ffmpeg -f concat -i file.txt -c copy output2.mp4



ffmpeg -i 540_header.mp4 -i 540_body.mp4 -filter_complex "[0:v:0][0:a:0][1:v:0][1:a:0]concat=n=2:v=1:a=1[outv][outa]" -map "[outv]" -map "[outa]" output.mp4



ffmpeg -i a.mp4 -i aa.mp4 -filter_complex "[0:v:0][0:a:0][1:v:0][1:a:0]concat=n=2:v=1:a=1:unsafe=1[outv][outa]" -map "[outv]" -map "[outa]" output5.mp4


ffmpeg -i ab.mov -pix_fmt yuv420p  ab.mp4



480.MOV
720.MOV
1080.MOV


ffmpeg -i 480.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 480.mp4
ffmpeg -i 720.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 720.mp4
ffmpeg -i 1080.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 1080.mp4

ffmpeg -i 1080.MOV -s "640x360" -pix_fmt yuv420p -vcodec copy -acodec copy 360.mp4

-s "${width}x${height}"

ffmpeg -i 480.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 480.ts
ffmpeg -i 720.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 720.ts
ffmpeg -i 1080.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1080.ts



ffmpeg -i 1080.mp4  -vf scale=360:-2,setsar=1:1 -c:v libx264 -c:a copy  360__.mp4


ffmpeg -i 33.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 111.ts
ffmpeg -i "concat:111.ts|480.ts" -acodec copy -vcodec copy -absf aac_adtstoasc 3output_480.mp4
ffmpeg -i "concat:111.ts|720.ts" -acodec copy -vcodec copy -absf aac_adtstoasc 3output_720.mp4
ffmpeg -i "concat:111.ts|1080.ts" -acodec copy -vcodec copy -absf aac_adtstoasc 3output_1080.mp4



for f in *.mp3
do
 ffmpeg -i "$f" -ss 19 -t $(( $(ffprobe -i "$f" -show_format -v quiet | sed -n 's/duration=//p') - 43)) -acodec copy "new_${f%.*}.${f##*.}"
done

ffprobe -i input.file -show_format | grep duration


ffmpeg -i test.mp4 -ss 00:00:00 -t 00:11:00 -acodec copy -vcodec copy test1.mp4


ffprobe -i input.file -show_format -v quiet | sed -n 's/duration=//p'

8541  ffmpeg -y -I 's01e01 - Magic Xylophone SDTV.mp4' -vn -ar 44100 -ac  -ab 192 -f 1.mp3
 8542  ffmpeg -y -i 's01e01 - Magic Xylophone SDTV.mp4' -vn -ar 44100 -ac  -ab 192 -f 1.mp3
 8543  ffmpeg -y -i 's01e01 - Magic Xylophone SDTV.mp4' -vn -ar 44100 -ab 192 -f 1.mp3
 8544  ffmpeg -y -i 's01e01 - Magic Xylophone SDTV.mp4' -vn -ar 44100 -ab 192 1.mp3
 8545  ffmpeg --help
 8548  for f in *.mp4\ndo\n\tffmpeg -y -i "$f" -vn -ar 44100 -ab 192 "${f%.*}.mp3"\ndone\n
 8550  for f in *.mp4\ndo\n\tffmpeg -y -i "$f" -vn -ar 44100 -ab 192 "${f%.*}.mp3"\ndone\n
 8552  for f in *.mp4\ndo\n\tffmpeg -y -i "$f" -vn -ar 44100 -ab 192 "${f%.*}.mp3"\ndone\n
 8654  ffmpeg -i 1.mp3 -ss 17 -t 00:02:08 -acodec copy 2.mp3
 8655  ffmpeg -i 1.mp3 -ss 19 -t 128 -acodec copy 2.mp3
 8656  ffmpeg -i 1.mp3 -ss 19 -t 100 -acodec copy 2.mp3
 8660  ffmpeg -y -i Penelope_21.Penelope_Makes_Biscuits.mp4 -vn -ar 44100 -ab 192 Penelope_21.mp3
 9797  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
 9799  ffmpeg -r --help
 9800  ffmpeg -h
 9823  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
 9842  ffmpeg -version
 9843  heroku buildpacks:add https://github.com/jonathanong/heroku-buildpack-ffmpeg-latest.git
 9856  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
 9890  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
 9987  ffmpeg -version
 9988  command -v ffmpeg
 9991  ffmpeg -version
 9992  ffmpeg --version
 9995  z ffmpeg
10014  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10016  z /Users/xinchchen/Documents/ffmpeg/final; clear; pwd
10024  ffmpeg -decoders | findstr qsv
10027  z /Users/xinchchen/Documents/ffmpeg/final; clear; pwd
10033  ffmpeg --version
10140  ffmpeg -i 123.mp4 123.mp3
10238  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10242  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10245  history | grep ffmpeg
10261  z /Users/xinchchen/Documents/ffmpeg/final; clear; pwd
10271  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10275  z /Users/xinchchen/Documents/ffmpeg/final; clear; pwd
10320  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10324  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10363  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10364  ffmpeg -i water.MOV aa.mp4
10365  ffmpeg -i aa.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output.mp4\n
10366  ffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i aa.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output.mp4\n
10368  ffmpeg -f concat -i file.txt -c copy output2.mp4
10369  ffmpeg -i "concat:1.ts|2.ts" -c copy output3.mp4
10372  ffmpeg -f concat -i file.txt -c copy output2.mp4
10373  ffmpeg -i a.mp4 -i aa.mp4 -filter_complex "[0:v:0][0:a:0][1:v:0][1:a:0]concat=n=2:v=1:a=1:unsafe=1[outv][outa]" -map "[outv]" -map "[outa]" output5.mp4\n
10374  ffmpeg aa.MOV aa.mp4
10375  ffmpeg -i aa.MOV aa.mp4
10376  ffmpeg -i ab.MOV ab.mp4
10377  ffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -c copy output3.mp4\nffmpeg -i "concat:input1.mpg|input2.mpg|input3.mpg" -c copy output.mpg\n
10378  ffmpeg -f concat -i file.txt -c copy output2.mp4\n
10382  ffmpeg -i "concat:a.mp4|ab.mp4" -c copy output8.mp4
10383  ffmpeg -i "concat:1.ts|2.ts" -c copy output3.mp4
10391  ffmpeg -i a.mp4 -vcodec copy -acodec copy 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy 2.ts\nffmpeg -i "concat:1.ts|2.ts" -c copy output33.mp4\n
10392  \nffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output555.mp4\n\n
10393  ffmpeg -i 1.mp4 -sameq 1.mpg\n  ffmpeg -i ab.mp4 -sameq 2.mpg\n  cat 1.mpg 2.mpg | ffmpeg -f mpeg -i - -sameq -vcodec mpeg4 output23.mp4\n
10396  ffmpeg -i ab.mov -pix_fmt yuv420p  ab.mp4
10399  \n\nffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output555.mp4\n\n
10402  ffmpeg -i ab.mov -vcodec copy -acodec copy aaa.mp4
10404  ffmpeg -i ab.mov -pix_fmt yuv420p -vcodec copy -acodec copy aaa.mp4
10410  \nffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i aaa.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output555.mp4\n\n
10411  ffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_ts.mp4\n
10412  ffmpeg -i ab.mov -pix_fmt yuv420p -vcodec copy -acodec copy ab.mp4\n
10413  ffmpeg -i a.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_ts.mp4\n
10414  ffmpeg -i "concat:a.mp4|ab.mp4" -acodec copy -vcodec copy -absf aac_adtstoasc output_concat.mp4\n
10415  z /Users/xinchchen/Documents/ffmpeg; clear; pwd
10417  ffmpeg -i c.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i ab.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_ts2.mp4\n
10418  ffmpeg -i a.mov -pix_fmt yuv420p -vcodec copy -acodec copy a.mp4
10419  ffmpeg -i a.mov -pix_fmt yuv420p -vcodec copy -acodec copy c.mp4
10421  ffmpeg -i 111.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts\nffmpeg -i c.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts\nffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_ts2.mp4\n
10422  ffmpeg -i 480.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 480.mp4\nffmpeg -i 720.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 720.mp4\nffmpeg -i 1080.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 1080.mp4\n
10423  \nffmpeg -i 480.mp4 -vcodec copy -acodec copy 480.ts\nffmpeg -i 720.mp4 -vcodec copy -acodec copy 720.ts\nffmpeg -i 1080.mp4 -vcodec copy -acodec copy 1080.ts\n\n
10424  \nffmpeg -i 480.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 480.ts\nffmpeg -i 720.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 720.ts\nffmpeg -i 1080.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1080.ts\n
10425  ffmpeg -i 111.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 111.ts\nffmpeg -i "concat:111.ts|480.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_480.mp4\nffmpeg -i "concat:111.ts|720.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_720.mp4\nffmpeg -i "concat:111.ts|1080.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_1080.mp4\n
10430  \nffmpeg -i 33.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 111.ts\nffmpeg -i "concat:111.ts|480.ts" -acodec copy -vcodec copy -absf aac_adtstoasc 3output_480.mp4\nffmpeg -i "concat:111.ts|720.ts" -acodec copy -vcodec copy -absf aac_adtstoasc 3output_720.mp4\nffmpeg -i "concat:111.ts|1080.ts" -acodec copy -vcodec copy -absf aac_adtstoasc 3output_1080.mp4\n\n
10439  ffmpeg -i 1080.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -s 640*368 watermark.ts
10441  ffmpeg -i 1080.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -vf "scale=640:368" watermark.ts
10442  ffmpeg -i 1080.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -vf scale=320:184  watermark.ts
10443  ffmpeg -i 1080.mp4 -vf scale=320:184  watermark.ts
10444  ffmpeg -i 1080.mp4 -vf "scale=640:368" -vcodec copy -acodec copy -vbsf h264_mp4toannexb  watermark.ts
10466  ffmpeg -i 1080.MOV -s "640x360" -pix_fmt yuv420p -vcodec copy -acodec copy 360.mp4
10467* z /Users/xinchchen/Documents/ffmpeg/New\ Folder\ With\ Items; clear; pwd
10468* ffmpeg -i 1080.MOV -s "640x360" -pix_fmt yuv420p -vcodec copy -acodec copy 360.mp4
10470  ffmpeg -i 1080.mp4 -s vga aaaa.mp4
10471* z /Users/xinchchen/Documents/ffmpeg/New\ Folder\ With\ Items; clear; pwd
10477  ffmpeg -i 1080.mp4  -vf scale=640x360  360__.mp4
10482  ffmpeg -i 1080.mp4  -vf scale=360:-2,setsar=1:1 -c:v libx264 -c:a copy  360__.mp4


2144  ffmpeg -y -loglevel 'repeat+info' -i 'file:Itsy Bitsy Spider _ Nursery Rhymes and Baby Songs _ YouTube Nursery Rhymes from Dave and Ava-GKIiZwUg00g.f137.mp4' -i 'file:Itsy Bitsy Spider _ Nursery Rhymes and Baby Songs _ YouTube Nursery Rhymes from Dave and Ava-GKIiZwUg00g.f251.webm' -c copy -map '0:v:0' -map '1:a:0' 'file:Itsy Bitsy Spider _ Nursery Rhymes and Baby Songs _ YouTube Nursery Rhymes from Dave and Ava-GKIiZwUg00g.temp.mp4'
 2334  ffmpeg
 2343  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k watermark.mp4
 2348  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v][1:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark2.mp4
 2349  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2359  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermark.mp4
 2374  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -filter_complex "[0:v][1:v]${w1}${w2}${w3}" -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2375  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2376  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "./watermark1.jpg" -i "./watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermark.mp4
 2377  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2380  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2382  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2383  sudo ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2387  sudo ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2389  ffmpeg
 2390  sudo ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2391  sudo ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i watermark1.jpeg -i watermark2.jpg -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermar1k.mp4
 2392  history | grep ffmpeg
 2393  Dffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermark.mp4
 2394  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermark.mp4
 2395  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2397  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2398  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2401  history | grep ffmpeg
 2404  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpeg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermark.mp4
 2405  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k waatermark.mp4
 2406  history | grep ffmpeg
 2407  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2408  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2409  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -filter_complex "[0:v][1:v]${w1}${w2}${w3}" -s 1280x720 -c:v h264_omx -b:v 2000k -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6" watermark.mp4
 2410  which ffmpeg
 2411  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k aaa.mp4
 2412  ffmpeg -i watermark1.jpg
 2415  ffmpeg -i watermark1.jpg
 2418  ffmpeg -i watermark1.jpg
 2419  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k aaa.mp4
 2423  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k aaa.mp4
 2433  sudo checkinstall --pkgname=ffmpeg -y \n
 2440  ffmpeg -i Tractors_for_CHILDREN-gA07ObAfGzg.mp4 -i "watermark1.jpg" -i "watermark2.jpg" -filter_complex "[0:v][1:v]overlay=5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))'[bg1];[bg1][2:v]overlay=main_w-overlay_w-5:main_h-overlay_h-5:enable='if(between(t,60,65),1,between(t,100,105))',drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=34:fontcolor=yellow@0.6:enable='if(between(t,60,65),1,between(t,100,105))'" -s 1280x720 -c:v h264_omx -b:v 2000k aaa.mp4
 2465  wget https://gist.githubusercontent.com/cxjava/f327420d10b84f108b65db788990de7c/raw/adcaf0cacf4e6e2e68436bbfcd8c6640f37b47c8/ffmpeg-rpi-4.sh
 2466  ./ffmpeg-rpi-4.sh
 2467  chmod +x ffmpeg-rpi-4.sh
 2468  ./ffmpeg-rpi-4.sh
 2470  ./ffmpeg-rpi-4.sh
 2475  ffmpeg
 2515  history | grep ffmpeg
 2533  ffmpeg -encoders | grep 264
