install: 
	git clone https://github.com/hatsunearu/PiSSTVpp.git
	sudo apt-get install build-essential libgd-dev libmagic-dev imagemagick ffmpeg jp2a -y
	cd PiSSTVpp
	make pisstvpp
	cd ..
	chmod +x webcamInTerm.sh
	chmod +x justTakePic.sh
	chmod +x loop_r36.sh

emit_r36-visu:
	mkdir -p ./images
	mkdir -p ./sstv_sounds

	./webcamInTerm.sh $(img).jpg
	magick ./images/$(img).jpg -resize '320x240^' -gravity center -extent 320x240 ./images/robot36_$(img).jpg
	./PiSSTVpp/pisstvpp -r 11025 -p r36 ./images/robot36_$(img).jpg
	mv ./images/robot36_$(img).jpg.wav ./sstv_sounds/robot36_$(img).jpg.wav
	amixer sset PCM 100%
	aplay sstv_sounds/robot36_$(img).jpg.wav
	#ffmpeg -i ./sstv_sounds/robot36_$(img).jpg.wav -af "volume=6dB" -f wav - | aplay

emit_r36:
	mkdir -p ./images
	mkdir -p ./sstv_sounds

	./justTakePic.sh $(img).jpg
	magick ./images/$(img).jpg -resize '320x240^' -gravity center -extent 320x240 ./images/robot36_$(img).jpg
	./PiSSTVpp/pisstvpp -r 11025 -p r36 ./images/robot36_$(img).jpg
	mv ./images/robot36_$(img).jpg.wav ./sstv_sounds/robot36_$(img).jpg.wav
	amixer sset PCM 100%
	aplay sstv_sounds/robot36_$(img).jpg.wav
	#ffmpeg -i ./sstv_sounds/robot36_$(img).jpg.wav -af "volume=6dB" -f wav - | aplay


clean-media:
	sudo rm -rf ./images
	sudo rm -rf ./sstv_sounds
