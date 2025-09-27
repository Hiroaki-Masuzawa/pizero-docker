xhost +
docker run -it --rm \
       --gpus all \
       --net=host \
       --env="DISPLAY" \
       --env="QT_X11_NO_MITSHM=1" \
       --env="QT_DEBUG_PLUGINS=1" \
       --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
       --volume=`pwd`:/userdir \
       -w /userdir \
       pizero bash
       # huggingface/lerobot-gpu bash
