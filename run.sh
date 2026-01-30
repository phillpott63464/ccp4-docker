xhost +local:root
#sudo docker compose up --build
sudo docker compose run --build --rm --service-ports ccp4

