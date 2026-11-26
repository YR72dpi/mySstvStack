# mySstvStack

Cette pile permet d'émettre des images SSTV Robot36 depuis une Raspberry Pi 2B avec une webcam et une radio reliée à la prise jack.

## Prérequis

- Raspberry Pi sous Raspberry Pi OS
- Webcam compatible avec `/dev/video0`
- Radio reliée à la sortie audio de la Raspberry Pi
- Projet cloné dans `/home/pi/mySstvStack` pour l'utilisation du service fourni
- Dépendances audio, vidéo et SSTV installées

## Installation

Depuis la racine du projet :

```bash
make install
```

Cette cible installe les paquets nécessaires, clone `PiSSTVpp` et prépare les scripts exécutables ainsi que les dossiers `images` et `sstv_sounds`.

## Utilisation du Makefile

### Émission automatique avec capture

```bash
make emit_r36 img=photo
```

Cette commande :

1. capture une image dans `images/photo.jpg` avec `justTakePic.sh`;
2. redimensionne et recadre l'image en 320 x 240 dans `images/robot36_photo.jpg`;
3. génère le fichier audio SSTV avec `PiSSTVpp/pisstvpp`;
4. déplace le WAV dans `sstv_sounds/robot36_photo.jpg.wav`;
5. règle le volume PCM à 100 % puis joue le fichier avec `aplay`.

### Émission avec aperçu terminal

```bash
make emit_r36-visu img=photo
```

Cette variante affiche les captures successives dans le terminal via `jp2a`. Appuyer sur `q` pour sélectionner l'image, puis Make poursuit automatiquement la conversion et l'émission.

### Émission d'une image déjà capturée

Pour produire et émettre une image existante :

```bash
make eachEmit img=photo
```

Il faut que `images/photo.jpg` existe déjà. Le nom passé à `img` ne doit pas contenir l'extension `.jpg`.

### Nettoyage des médias

```bash
make clean-media
```

Cette commande supprime les dossiers `images` et `sstv_sounds`, ainsi que toutes les captures et tous les fichiers SSTV qu'ils contiennent.

## Boucle Robot36

`loop_r36.sh` réalise en continu une capture puis une émission toutes les 90 secondes :

```bash
chmod +x loop_r36.sh
./loop_r36.sh
```

Pour arrêter la boucle, utiliser `Ctrl+C` dans le terminal.

Chaque cycle :

- génère un nom à partir de la date et de l'heure;
- lance `make emit_r36`;
- attend le temps restant jusqu'à atteindre l'intervalle de 90 secondes.

La durée de chaque émission varie selon l'image et les réglages SSTV. Les variables modifiables en tête du script sont :

```bash
INTERVAL=90
EMIT_DURATION=36
```

`EMIT_DURATION` est informatif dans la version actuelle et ne contrôle pas directement la durée de `aplay`.

## Service systemd

Le fichier `sstv.service` démarre `loop_r36.sh` automatiquement au démarrage de la Raspberry Pi.

### Installation du service

Depuis la racine du projet :

```bash
sudo cp sstv.service /etc/systemd/system/sstv.service
sudo systemctl daemon-reload
sudo systemctl enable sstv.service
sudo systemctl start sstv.service
```

Le fichier fourni démarre sous l'utilisateur `pi` et utilise `/home/pi/mySstvStack`. Si le projet est installé ailleurs ou sous un autre utilisateur, modifier ces lignes dans `sstv.service` avant l'installation :

```ini
User=pi
WorkingDirectory=/home/pi/mySstvStack
ExecStart=/home/pi/mySstvStack/loop_r36.sh
```

### Commandes du service

```bash
sudo systemctl status sstv.service
sudo systemctl stop sstv.service
sudo systemctl start sstv.service
sudo systemctl restart sstv.service
sudo systemctl disable sstv.service
journalctl -u sstv.service -f
```

`Restart=on-failure` redémarre automatiquement le service après une défaillance, avec un délai de 5 secondes.

## Fichiers produits

- `images/*.jpg` : captures brutes;
- `images/robot36_*.jpg` : images prêtes pour l'encodage SSTV;
- `sstv_sounds/robot36_*.jpg.wav` : signaux SSTV WAV;
- les fichiers sont nommés avec un horodatage lorsque le script de boucle est utilisé.
