# Only needed to re-run if the public interfaces in the .h and python changes.
# The Python folder in /usr/include/pythonX.XX (and specifically the file Python.h) has to exist.
# Install Python3.11 libraries as:
# sudo apt install software-properties-common -y
# sudo add-apt-repository ppa:deadsnakes/ppa
# sudo apt-get install libpython3.11-dev
# sudo apt install swig
# Otherwise, it is good to copy the compressed folder python3.11 to the location /usr/include/ as: sudo tar -xf python3_11_headers.tar.xz -C /usr/include (first create python3.11 directory in /usr/include/ "sudo mkdir python3.11")
swig -c++ -threads -python QtransportLayerAgent.i
g++ -O2 -g -fPIC -pthread -c QtransportLayerAgentH.cpp
g++ -O2 -g -fPIC -c QtransportLayerAgent_wrap.cxx -I/usr/include/python3.11 -I../.qlan_env/lib/python3.11/site-packages/numpy/core/include
g++ -shared -pthread QtransportLayerAgentH.o QtransportLayerAgent_wrap.o -o _QtransportLayerAgent.so
