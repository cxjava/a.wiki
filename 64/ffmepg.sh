ffmpeg -i a.mp4 -vcodec copy -acodec copy 1.ts
ffmpeg -i ab.mp4 -vcodec copy -acodec copy 2.ts
ffmpeg -i "concat:1.ts|2.ts" -c copy output33.mp4

ffmpeg -i "concat:input1.mpg|input2.mpg|input3.mpg" -c copy output.mpg



#!/bin/bash

ff() {
	video="$1"
	dir=$(pwd -P)

	width=$(ffprobe -i "$video" -show_streams -v quiet | sed -n 's/width=//p' | head -n 1)
	height=$(ffprobe -i "$video" -show_streams -v quiet | sed -n 's/height=//p'| head -n 1)
	echo "分辨率是：${width}*${height}"

	if [ -f "${dir}/${width}_${height}.ts" ]; then
		echo "开始增加最后3秒水印 ${video} "
		ffmpeg -i "$video" -vcodec copy -acodec copy -vbsf h264_mp4toannexb "${video}.ts"
		rm $video
		ffmpeg -i "concat:${video}.ts|${width}_${height}.ts" -acodec copy -vcodec copy -absf aac_adtstoasc -movflags faststart -f mp4 -y "${video}_${width}_${height}.mp4"
		rm "${video}.ts"
	fi
}


for f in "Blippi_Live_More_Locations_SOON-BI_0ROCsmCc.mp4" "Garbage_Trucks_for_kids_-_recycling_and_dumping_trash_with_Blippi_Toys_learn_colors-0Qww3JWkdGg.mp4" "Fun_Blippi_Songs_For_Kids_Finger_Family_Nursery_Rhymes-kH8pBirqWF4.mp4" "Blippi_Toys_with_an_Ambulance_Teach_Colors-oTLZ4Essy8o.mp4" "Learn_Sizes_with_Fire_Trucks_Blippi_Toys_Smallest_to_Biggest-DuV6uJbD8Is.mp4" "Backhoe_Bulldozer_for_Kids_-_Construction_Toys_with_Blippi_Learn_Letters-e_oMxWVcbk0.mp4" "Fun_Blippi_Monster_Truck_Egg_Hunt_Learn_Colors_with_Blippi-G-Pq1XLNTlY.mp4" "Animal_Songs_for_Children_The_Tortoise_Song_by_Blippi-Wh4Jt92riGI.mp4" "Helicopter_Toy_with_Blippi_Toys_Videos_for_Preschoolers-Vyu23gNly5E.mp4" "Backhoe_for_Children_Blippi_Toys_fun_Construction_Vehicles-CQQImhSVx1o.mp4" "Learn_the_Alphabet_with_Blippi_Toys_School_Bus_Song-LH3h9bNWQ6E.mp4" "Learn_the_Parts_of_an_Excavator_with_Blippi_Toys-rfG7dGlD9Pc.mp4" "Learn_Colors_for_Toddlers_with_Blippi_Toys_Garbage_Truck_Toy-WzQaiGs8Bs4.mp4" "The_Learn_Colors_for_Toddlers_during_the_Blippi_Toys_Fashion_Show-1InSbLNhQAs.mp4" "The_Blippi_Toys_Construction_Crew_Building_A_Jump_Pit-YqoeuV29Occ.mp4" "Tractor_Toys_with_Blippi_Educational_Videos_for_Preschoolers-O5t7yq7wmyE.mp4" "Tractor_toy_for_toddlers_-_Learn_colors_and_toys_and_animals_for_children-x72mFO4QCtw.mp4" "Dump_Truck_and_Excavator_Counting_Learn_to_Count_with_Blippi_Toys-oS7zHMS-o1A.mp4" "Funny_Fun_Pizza_Song_by_Blippi_Foods_for_Kids-rAPg4QdnwCI.mp4" "Learn_to_spell_Police_Car_with_Blippi_Toys-4lcLvrYEbT8.mp4" "Blippi_plays_with_Construction_Cones_Videos_for_babies-llQnOrvPo2k.mp4" "The_Blippi_Snow_Angel_Winter_fun_for_Children-hNAC-fVAyGM.mp4" "Learn_Colors_with_Blippi_The_Blue_Song_Songs_for_Kids-LtZ9pB6cWuk.mp4" "Learn_about_Diggers_for_Children_with_Blippi_Parts_of_an_Excavator-oO4Ju1Xi6x0.mp4" "School_Bus_Toy_with_Blippi_Wheels_On_The_Bus_Song-v6jvc3ukqL0.mp4" "Blippi_Halloween_Song_Crushes_Pumpkin_with_Roller_Construction_Vehicle-sHRWUTHUELA.mp4" "Dinosaurs_for_Kids_with_Blippi_Dinosaur_Song_and_Toys-Z8oWnCi_Vaw.mp4" "Trains_for_Children_by_Blippi_The_Train_Song-Go9nXFVbFDM.mp4" "Blippi_Volcano_and_Dinosaur_Song_Science_for_Children-eU4qSPbVtu4.mp4" "Learn_Colors_of_Machines_with_Blippi_Colorful_Balls-pMbg_SxC6uY.mp4" "Tractors_for_Children_Blippi_Toys_-_TRACTOR_SONG-GMKsxTqQu5o.mp4" "Blippi_Toys_Fire_Trucks_for_Children_FIRE_TRUCK_SONG-cEH1RpPh_l8.mp4" "Blippi_at_the_Children_s_Museum_to_see_Vehicles_for_Kids_Transportation_Song-0DiKJZ4krO8.mp4" "Fun_in_the_Snow_with_Blippi_Plush_Doll_and_Backhoe_Digger-AlupMaSfvWQ.mp4" "Learn_Colors_for_Toddlers_with_Blippi_Toys_BOATS-oMNoCylTnlA.mp4" "Christmas_Presents_with_Blippi_Toys_Learn_to_Count_for_Toddlers-uKF0OxIGWTs.mp4" "Blippi_Jet_Ski_Boats_for_Children_Educational_Videos_for_Toddlers-98AP1-eJX3Y.mp4" "Monster_Truck_Toys_for_Kids_-_learn_Shapes_of_the_trucks_while_jumping_and_hiking-bcshwUhRt_E.mp4" "Color_Songs_For_Kindergarten_Fun_Blippi_Song-MxohtnbJDwM.mp4" "Boats_for_Kids_with_Blippi_Learn_Colors_in_the_Hot_Tub-mwElEhIF8NY.mp4" "Learn_Diggers_for_Children_with_Blippi_Videos_for_Toddlers-lvYdi432OjQ.mp4" "Learn_Colors_with_Blippi_Playing_at_the_Playground-q1fjTVPz0h4.mp4" "Learn_Colors_with_Blippi_Toy_Store_in_4K_-_Educational_videos_for_Preschoolers-hAP0e7XpG98.mp4" "The_Blippi_Lamborghini_Race_Car_Video_Learn_About_Vehicles_for_Kids-mu6RrR4mIMQ.mp4" "Theme_Park_rides_with_Blippi_Theme_Park_Song-o7WRp-6lNAk.mp4" "Blippi_at_an_Amusement_Park_Learning_Colors_at_the_Carnival-yscr5dcwbic.mp4" "At_an_Indoor_Play_Place_with_Blippi_Learning_is_fun-GkRt9woaGV8.mp4" "Blippi_Slime_Sink_or_Float_Science_for_Kids-qzfXqBi21-A.mp4" "Potato_Heads_with_Blippi_on_the_Farm_Videos_for_Toddlers-YhXF2QXNbWk.mp4" "Compilation_of_Blippi_Toys_Videos_Fire_Trucks_and_more-ctK6mNyVpHQ.mp4" "Busses_for_Children_with_Blippi_The_Blippi_Bus_Song_for_Kids-YQCZRQQ19E0.mp4" "Blippi_on_the_Beach_with_Sand_Toys_Learning_Colors_for_Children-vHQjvrFUdrE.mp4" "Trains_for_Kids_by_Blippi_Educational_Videos_for_Toddlers_and_Children-WMo6SrDmaGY.mp4" "Learn_about_Forklifts_with_Blippi_Construction_Trucks_for_Children-e7M2Vo0GrAw.mp4" "Learn_about_Construction_Trucks_with_Blippi_Toys-OQ7Ht6NV2ZM.mp4" "Ball_Pit_with_Blippi_-_Colorful_Surprise_Educational_Videos_for_Kids-EjLv0Fbfn_M.mp4" "Cherry_Farm_Tour_with_Blippi_Healthy_Eating_for_Children-gpn367VW75o.mp4" "Learn_Colors_with_Monster_Trucks_for_Children_with_Blippi-uXaifgOV_8U.mp4" "Blippi_Playing_at_a_Play_Place_Learning_about_Colors_and_Muscles_for_Kids-hCKm7y-npcM.mp4" "Garbage_Trucks_For_Kids_With_Blippi_Educational_Toy_Videos_For_Children-i7E1hL403Jo.mp4" "Educational_Trains_for_Kids_Blippi_Train_Song_and_more-odTEVFBWJ68.mp4" "Learn_Colors_with_Blippi_at_an_Indoor_Trampoline_Park-TX-jjzzTkhk.mp4" "Machines_for_Kids_with_Blippi_Learn_About_Vacuum_Trucks-r7rBvIAMljs.mp4" "Blippi_Truck_Wash_Truck_Videos_for_Children_by_Blippi-Jwu0yNc0tXg.mp4" "Monster_Trucks_with_Blippi_Toys_Monster_truck_Song_for_Kids-rvirXBov-4M.mp4" "Blippi_at_the_Indoor_Play_Place_Learning_Movements-rZgkDxbEXZs.mp4" "Winter_Blippi_Video_Play_Time_in_the_Snow_with_Snowmobile-J_pKNAldA8I.mp4" "Blippi_Visits_an_Animal_Shelter_Learn_Animals_for_Children_and_The_Pet_Song-BkANTp128rc.mp4" "Learn_Emotions_with_Blippi_at_the_Play_Place_Learn_Colors_and_more-MGW7V88HxOY.mp4" "Learn_Verbs_with_Blippi_Educational_Digger_Videos_for_Kids-fhzRq7knmcg.mp4" "Who_Stole_My_Lunch_Blippi_Children_s_Problem_Solving_Video-xW14hQrjDdY.mp4" "Garbage_Truck_with_Blippi_Toys_Educational_Toy_Videos_for_Children-K8Pax3y2YnM.mp4" "Educational_Videos_for_Kids_with_Blippi_Explore_A_Bulldozer_Construction_Truck-6pqCWWJs6CU.mp4" "Blippi_Firefighting_Helicopter_Learn_Machines_for_Kids_with_Songs_for_Children-lT2C3nk5EkI.mp4" "Learn_Fruits_with_Blippi_Educational_Indoor_Playground_Videos_for_Kids-H7FUoV7R_w4.mp4" "Educational_Toy_Videos_for_Children_with_Blippi_4K_Toy_Store_and_More-GDQovUTdvyc.mp4" "Blippi_Toy_Videos_for_Children_Learn_Letters_Backhoe_Compilation-Da9EG6F38Qs.mp4" "Learning_Words_with_Blippi_at_the_Trampoline_Park_Videos_for_Toddlers-d450fEnnb-s.mp4" "The_Indoor_Playground_with_Blippi_Learn_Colors_and_more-_Mhem1xH2aA.mp4" "Science_Videos_for_Kids_with_Blippi_Sink_or_Float-oIYr10Nntbw.mp4" "Blippi_Learns_the_5_Senses_at_a_Play_Place_Educational_Toddler_Videos-unFi4BnFda0.mp4" "Dinosaur_Song_and_more_by_Blippi_Videos_for_Toddlers-7b4CJsTRmMg.mp4" "Monster_Truck_Toy_and_others_in_this_videos_for_toddlers_-_21_minutes_with_Blippi_Toys-I3cNsu92nHE.mp4" "Learn_Body_Parts_with_Blippi_Educational_Videos_for_Toddlers-cG4WXPO5agg.mp4" "Learn_Colors_with_Blippi_Educational_Videos_for_Toddlers_Color_Boxes-0ElfdZfW8xc.mp4" "Animals_for_Children_with_Blippi_The_Sting_Ray_and_Fish-fKy43DZ8NU8.mp4" "Learn_Colors_and_Learn_Shapes_with_Blippi_Educational_Indoor_Play_Place-zxA49vlyop0.mp4" "Construction_Vehicles_for_Kids_with_Blippi_Skid_Steer-xc2HkBH3PtM.mp4" "Blippi_Police_Car_Tour_Songs_for_Kids_of_the_Police_Car_Song-FXqZ_W71Mbw.mp4" "Blippi_at_the_Zoo_Learn_Animals_for_Children_and_Toddlers-UksLudzbUdU.mp4" "Blippi_Plays_at_the_Indoor_Play_Place_Learn_Street_Signs_for_Kids-myRZ_pNB3B0.mp4" "Blippi_Tools_for_Kids_Tools_Song_and_Clean_Up_Song_for_Children-q7ntpU-egbE.mp4" "Educational_Videos_for_Preschoolers_with_Blippi_Outdoor_Park-J4ST8F3_3kU.mp4" "Blippi_Learns_How_to_Snowboard_Winter_Outdoor_Activities_for_Children-6SZwShdOGlU.mp4" "Blippi_at_the_Baseball_Stadium_Sports_and_Outdoor_Activities_for_Kids-TVDVDfP79tg.mp4" "Compilation_of_Blippi_Toys_Videos_Garbage_Trucks_and_more-qbVo6EGpVH8.mp4" "Blippi_Plays_at_the_Children_s_Museum_Learn_Colors_for_Toddlers-hMS02SgR6Is.mp4" "Blippi_Playing_at_a_Children_s_Museum_Colors_for_Toddlers-3DBfEqTkvCE.mp4" "Blippi_Videos_for_Kids_Playing_with_Sand_Toys_and_More_30_Mins-_D2gsEY8f6w.mp4" "The_Pizza_Song_for_Kids_and_more_Blippi_Videos_for_Toddlers-5MMMOH29OzQ.mp4" "Blippi_Explores_Fire_Trucks_for_Children_Blippi_Fire_Truck_Song-CjbC9wAErts.mp4" "Educational_Videos_for_Toddlers_with_Blippi_Backhoes_and_Colors-kUgecAkXOB0.mp4" "Blippi_Visits_the_Zoo_Fun_Animals_for_Children_and_Toddlers-MutkoAXJcnU.mp4" "Blippi_Explores_the_Pacific_Science_Center_Educational_Videos_for_Toddlers-5tCu81Ivpc4.mp4" "Blippi_Dinosaur_Surprise_Egg_Hunt_Dinosaurs_for_Kids-u1sYaKlFrWc.mp4" "Blippi_and_Airplanes_for_Kids_Educational_Videos_for_Toddlers_and_The_Seaplane_Song-uhHmR7zlGbg.mp4" "Blippi_Learns_at_the_Children_s_Museum_Learn_to_Count_for_Toddlers_and_more-2arNc0AaaM4.mp4" "Blippi_Toys_for_Kids_Educational_Videos_for_Toddlers-pFaxYleUATc.mp4" "Indoor_Playground_and_Trampoline_Park_with_Blippi-vH_gHahUIMA.mp4" "Learn_Colors_with_Blippi_at_the_Indoor_Playground_1_Hour-ihIVEO9maWI.mp4" "Police_Cars_for_Kids_with_Blippi_Toys_Educational_Videos_for_Toddlers-TSH8ChxUZM8.mp4" "1_Hour_Compilation_with_Blippi_Playing_at_the_Children_s_Museum_and_More-h9kgnG7EiG0.mp4" "Car_Wash_with_Blippi_Washing_the_Big_Red_Truck-DtFDan6_LFU.mp4" "Blippi_Educational_Videos_for_Kids_Machines_and_More_Compilation-HDpna0IiHmA.mp4" "Blippi_Fire_Trucks_for_Toddlers_1_Hour_Educational_Videos_for_Children-Rq-coOBsOgU.mp4" "Blippi_at_the_Play_Place_and_Learn_Colors_Compilation_Safe_Educational_Videos_for_Children-__Se7eA1SE8.mp4" "Blippi_Videos_for_Toddlers_Learning_at_the_Children_s_Museum-EL7LNGzL0cc.mp4" "Learning_with_Blippi_at_the_Play_Place_Ultimate_Playground_Compilation-KuLy3mePMnk.mp4" "Educational_Videos_for_Toddlers_with_Blippi_Toys_1_Hour_of_Playground_and_Animals-9Y3e_agATB4.mp4" ; do
 ff $f
done

# ff "$1"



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

ffmpeg -i a.mp4 -vcodec copy -acodec copy 1.ts
ffmpeg -i ab.mp4 -vcodec copy -acodec copy 2.ts
ffmpeg -i "concat:1.ts|2.ts" -c copy output33.mp4

ffmpeg -i "concat:input1.mpg|input2.mpg|input3.mpg" -c copy output.mpg



ffmpeg -i 111.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 1.ts
ffmpeg -i c.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb 2.ts
ffmpeg -i "concat:1.ts|2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc output_ts2.mp4



ffmpeg -i "concat:a.mp4|ab.mp4" -acodec copy -vcodec copy -absf aac_adtstoasc output_concat.mp4


ffmpeg -i 1.mp4 -sameq 1.mpg
  ffmpeg -i ab.mp4 -sameq 2.mpg
  cat 1.mpg 2.mpg | ffmpeg -f mpeg -i - -sameq -vcodec mpeg4 output23.mp4

cat 1.mpg 2.mpg | ffmpeg -fflags +igndts -i - -map 0:0 -map 0:2 -c:v copy -c:a copy OUTPUT.mp4



ffmpeg -i "concat:a.mp4|ab.mp4" -c copy output8.mp4


ffmpeg -f concat -i file.txt -c copy output2.mp4



ffmpeg -i 540_header.mp4 -i 540_body.mp4 -filter_complex "[0:v:0][0:a:0][1:v:0][1:a:0]concat=n=2:v=1:a=1[outv][outa]" -map "[outv]" -map "[outa]" output.mp4



ffmpeg -i a.mp4 -i aa.mp4 -filter_complex "[0:v:0][0:a:0][1:v:0][1:a:0]concat=n=2:v=1:a=1:unsafe=1[outv][outa]" -map "[outv]" -map "[outa]" output5.mp4


ffmpeg -i ab.mov -pix_fmt yuv420p  ab.mp4



480.MOV
720.MOV
1080.MOV





ffmpeg -i 720.MOV -pix_fmt yuv420p -video_track_timescale 30 -vcodec copy -acodec copy 720.mp4
rm 1280_720.ts
ffmpeg -i 720.mp4 -pix_fmt yuv420p -vcodec copy -video_track_timescale 30 -acodec copy -vbsf h264_mp4toannexb 1280_720.ts

ffprobe 1280_720.ts
ffprobe 2.mp4.ts

ffmpeg -i "concat:2.mp4.ts|1280_720.ts" -c copy -bsf:a aac_adtstoasc -video_track_timescale 30 "2.mp4.ts.mp4"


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


ffmpeg -i 2.MOV -q 0 -pix_fmt yuv420p -video_track_timescale 30 -r 25 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -vf fps=30 2.ts

ffmpeg -i 2.MOV -vcodec copy -acodec copy -vbsf h264_mp4toannexb -pix_fmt yuv420p  -y 2.mp4
ffmpeg -i 2.MOV -vcodec copy -acodec copy  -y 2.mp4

ffmpeg -i 2.MOV -vf "scale=1280x720,setsar=1:1" -video_track_timescale 90000 -c:v libx264 -profile:v high -r 30000/1001 -pix_fmt yuv420p -acodec copy -y 2.mp4

ffmpeg -i 2.mp4 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -f mpegts -b:v 1M -y 2.ts


ffmpeg -i 22.mp4 -vcodec copy -acodec copy -y 22.ts

ffmpeg -i "concat:22.ts|2.ts" -acodec copy -vcodec copy -bsf:a aac_adtstoasc -y output_ts2.mp4

ffmpeg -i "concat:22.mp4|2.mp4" -c copy -f mp4 -y output_ts2.mp4


ffmpeg -f concat -safe 0 -i file.txt -c copy -y output2.mp4


ffmpeg -i 22.mp4 -video_track_timescale 90000 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -f mpegts -y 22.ts
ffmpeg -i 2.mp4 -video_track_timescale 90000 -vcodec copy -acodec copy -vbsf h264_mp4toannexb -f mpegts -y 2.ts

ffmpeg -fflags +igndts -r 30000/1001 -i "concat:2.ts|22.ts" -acodec copy -vcodec copy -bsf:a aac_adtstoasc -y output_ts2.mp4


ffmpeg -i 2.MOV -vf "scale=1280x720,setsar=1:1" -video_track_timescale 90000 -c:v libx264 -profile:v high -r 30000/1001 -pix_fmt yuv420p -acodec copy -y 2.mp4



    ffmpeg -i "concat:22.ts|2.ts" -video_track_timescale 25 -acodec copy -vcodec copy -absf aac_adtstoasc -movflags faststart -f mp4 output.mp4


ffprobe 22.ts
ffprobe 2.ts


( echo file '22.mp4' & echo file '2.mp4' ) | ffmpeg -y file,pipe -f concat -i pipe: -c copy output---.mp4

( echo file '22.mp4' & echo file '2.mp4' ) | ffmpeg -y -f concat -acodec copy -vcodec copy -bsf:a aac_adtstoasc output---.mp4



ffmpeg -i 2.mp4 -c:a pcm_s16le 2.mov
ffmpeg -i 22.mp4 -c:a pcm_s16le 22.mov


ffmpeg -f concat -safe 0 -i files.txt -c:v copy concat.mp4



ffmpeg -y -i 2.mp4 -c copy -bsf:v h264_mp4toannexb -f mpegts -y 2.mp4.ts
ffmpeg -y -i 22.mp4 -c copy -bsf:v h264_mp4toannexb -f mpegts -y 22.mp4.ts


cat 22.ts 2.ts | ffmpeg -fflags +igndts -i - -map 0:0 -map 0:2 -c:v copy -c:a copy OUTPUT3.mp4


ffmpeg -i "concat:2.ts|22.ts" -acodec copy -vcodec copy -bsf:a aac_adtstoasc -video_track_timescale 600 -y output_ts2.mp4


ffmpeg -y -i "concat:22.mp4.ts|2.mp4.ts" -c:v libx264 -preset ultrafast -crf 20 -vf fps=60 -b:v 8M -minrate 8M -maxrate 12M -bufsize -8M -c:a aac -b:a 256k -y output.mp4



ffmpeg -i b.mp4 -video_track_timescale 90000 -r 30000/1001 -pix_fmt yuv420p  -vcodec copy -acodec copy -vbsf h264_mp4toannexb -y output1.ts
ffmpeg -i 2.mov  -video_track_timescale 90000 -r 30000/1001 -pix_fmt yuv420p -vcodec copy -acodec copy -vbsf h264_mp4toannexb -y output2.ts

ffmpeg -i "concat:output1.ts|output2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc -movflags faststart -f mp4 -y output.mp4


ffmpeg -f concat -i file.txt -acodec copy -vcodec copy -absf aac_adtstoasc -y output.mp4

ffmpeg -i "concat:output1.ts|output2.ts" -acodec copy -vcodec copy -absf aac_adtstoasc -movflags faststart -f mp4 -y output.mp4


使用ffmpeg合并MP4文件

ffmpeg -i "Apache Sqoop Tutorial Part 1.mp4" -c copy -bsf:v h264_mp4toannexb -f mpegts intermediate1.ts
ffmpeg -i "Apache Sqoop Tutorial Part 2.mp4" -c copy -bsf:v h264_mp4toannexb -f mpegts intermediate2.ts
ffmpeg -i "Apache Sqoop Tutorial Part 3.mp4" -c copy -bsf:v h264_mp4toannexb -f mpegts intermediate3.ts
ffmpeg -i "Apache Sqoop Tutorial Part 4.mp4" -c copy -bsf:v h264_mp4toannexb -f mpegts intermediate4.ts
ffmpeg -i "concat:intermediate1.ts|intermediate2.ts|intermediate3.ts|intermediate4.ts" -c copy -bsf:a aac_adtstoasc "Apache Sqoop Tutorial.mp4"

ffprobe output1.ts
ffprobe output2.ts

# -->(.+)\n(.+)\n(.+)\n\n

#-->$1\n$2 $3\n\n

ffmpeg -i 1.mp4 -vf "subtitles=1.srt:force_style='Fontsize=10,MarginV=2,BorderStyle=1,Outline=1,Shadow=0,PrimaryColour=&HFFFFFF&,OutlineColour=&H853F1B&,Spacing=2'" -c:a copy -y output.mp4

ffmpeg -i 480.MOV -pix_fmt yuv420p -vcodec copy -acodec copy 480.mp4
ffmpeg -i 2.MOV -vcodec copy -acodec copy -vbsf h264_mp4toannexb -y 720.ts
ffmpeg -i 1.MOV -vcodec copy -acodec copy -vbsf h264_mp4toannexb -y 1080.ts


ffmpeg -y -loglevel 'repeat+info' -i 'file:22.ts' -i 'file:2.ts' -c copy 'file:outaaaa.mp4'

ffmpeg -i input.srt output.ass

ffmpeg -i "布鲁伊 第02集 爸爸机器人.mp4" -vf ass="ass/s01e02 - Daddy Robot SDTV.en.ass" -c:v h264_omx -b:v 0 -y "布鲁伊 第02集 爸爸机器人.en_cn.mp4"

ffmpeg -i "s01e01 - Magic Xylophone SDTV.mp4" -vf ass="ass/s01e01 - Magic Xylophone SDTV.en.ass" -c:v h264_omx -b:v 0 -y "s01e01 - Magic Xylophone SDTV.en.mp4"
ffmpeg -i "s01e02 - Daddy Robot SDTV.mp4" -vf ass="ass/s01e02 - Daddy Robot SDTV.en.ass" -c:v h264_omx -b:v 0 -y "s01e02 - Daddy Robot SDTV.en.mp4"
ffmpeg -i "s01e03 - Shadowlands SDTV.mp4" -vf ass="ass/s01e03 - Shadowlands SDTV.en.ass" -c:v h264_omx -b:v 0 -y "s01e03 - Shadowlands SDTV.en.mp4"
ffmpeg -i "s01e04 - Keepy Uppy SDTV.mp4" -vf ass="ass/s01e04 - Keepy Uppy SDTV.en.ass" -c:v h264_omx -b:v 0 -y "s01e04 - Keepy Uppy SDTV.en.mp4"

ffmpeg -i "22.mp4" -vf "subtitles='2.srt':force_style='Fontsize=10,MarginV=2,BorderStyle=1,Outline=1,Shadow=0,PrimaryColour=&HFFFFFF&,OutlineColour=&H000000&,Spacing=2',scale=1920x1080,setsar=1:1" -r 25 -c:a copy -crf 18 -preset fast -profile:v high -movflags faststart -y output1.mp4



ffmpeg -i "11.mp4" -vf "scale=1920x1080,setsar=1:1" -r 25 -c:a copy -crf 18 -preset fast -profile:v high -movflags faststart -y output1.mp4



		ffmpeg -i "$video" -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w):fontsize=18:fontcolor=black:enable=${enable},scale=1920x1080,setsar=1:1" -c:v h264_omx -b:v 0 -r 25 -c:a copy -crf 18 -preset fast -profile:v high -movflags faststart -y "${outdir}/${video}_watermark.mp4" </dev/null

		# ffmpeg -c:v h264_mmal -i "$video" -i "$dir/watermark1.jpg" -i "$dir/watermark2.jpg" -filter_complex "[0:v][1:v]${w1}${w2}${w3}" -c:v h264_omx -preset slow -crf 18 -c:a copy -b:v 1000k "${outdir}/${video}_watermark.mp4" </dev/null
		# ffmpeg -i "$video" -i "$dir/watermark1.jpg" -i "$dir/watermark2.jpg" -filter_complex "[0:v][1:v]${w1}${w2}${w3}" -c:v h264_omx -b:v 1000k -crf 1 -preset veryslow -y "${outdir}/${video}_watermark_yu.mp4" </dev/null
		# ffmpeg -i "$video" -i "$dir/watermark1.jpg" -i "$dir/watermark2.jpg" -filter_complex "[0:v][1:v]${w1}${w2}${w3}" -c:v h264_omx -b:v 0 -y "${outdir}/${video}_watermark_yu.mp4" </dev/null
		# ffmpeg -i "$video" -i "$dir/watermark1.jpg" -i "$dir/watermark2.jpg" -filter_complex "[0:v][1:v]${w1}${w2}${w3}" -y "${outdir}/${video}_watermark_yu.mp4" </dev/null
		# ffmpeg -i "$video" -filter_complex "[0:v]${w3}" -c:v h264_omx -b:v 1000k -crf 1 -preset veryslow -y "${outdir}/${video}_watermark.mp4" </dev/null
		# ffmpeg -i "$video" -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w)/2:fontsize=24:fontcolor=yellow@1:enable=${enable},scale=1920x1080,setsar=1:1" -r 25 -c:a copy -crf 18 -preset fast -profile:v high -movflags faststart -y "${outdir}/${video}_watermark.mp4" </dev/null
		ffmpeg -i "$video" -filter_complex "[0:v]drawtext=fontfile=simhei.ttf:textfile=text.txt:y=10:x=(w-text_w):fontsize=18:fontcolor=black:enable=${enable},scale=1920x1080,setsar=1:1" -c:v h264_omx -b:v 0 -movflags faststart -y "${outdir}/${video}_watermark.mp4" </dev/null
		# ffmpeg -i "11.mp4" -vf "scale=1920x1080,setsar=1:1" -r 25 -c:a copy -crf 18 -preset fast -profile:v high -movflags faststart -y output1.mp4

youtube-dl --proxy http://127.0.0.1:1087 "https://www.youtube.com/watch?v=RI6UT82cB_E" -f "bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang en

youtube-dl --proxy http://127.0.0.1:1087 -f "bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080]" -o '%(upload_date)s.%(title)s-%(id)s.%(ext)s' -v --restrict-filenames --merge-output-format mp4 --write-sub --sub-lang en --embed-subs --exec "mkdir temp && ffmpeg -i {} -vf subtitles={}:force_style='FontName=Arial' -acodec copy temp/{} && mv -f temp/{} {} && rm -r temp" "https://www.youtube.com/watch?v=RI6UT82cB_E"



https://www.youtube.com/watch?v=4aldPmVDxHg

youtube-dl --list-subs --proxy http://127.0.0.1:1087 "https://www.youtube.com/watch?v=4aldPmVDxHg" -v
youtube-dl --write-sub --skip-download --proxy http://127.0.0.1:1087 "https://www.youtube.com/watch?v=RI6UT82cB_E" -v


