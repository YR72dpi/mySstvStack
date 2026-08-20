install: 
	git clone https://github.com/hatsunearu/PiSSTVpp.git
	sudo apt-get install build-essential libgd-dev libmagic-dev imagemagick ffmpeg jp2a -y
	cd PiSSTVpp
	make pisstvpp
	cd ..
	chmod +x webcamInTerm.sh

emettre_r36:
	mkdir -p ./images
	mkdir -p ./sstv_sounds

	./webcamInTerm.sh $(img).jpg
	magick ./images/$(img).jpg -resize '320x240^' -gravity center -extent 320x240 ./images/robot36_$(img).jpg
	./PiSSTVpp/pisstvpp -r 22050 -p r36 ./images/robot36_$(img).jpg
	mv ./images/robot36_$(img).jpg.wav ./sstv_sounds/robot36_$(img).jpg.wav
	aplay sstv_sounds/robot36_$(img).jpg.wav

clean-media:
	sudo rm -rf ./images
	sudo rm -rf ./sstv_sounds
