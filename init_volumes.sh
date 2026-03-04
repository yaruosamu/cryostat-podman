#/bin/bash

for i in *.tar.gz ; do \
    f=$(echo $i | cut -d. -f1); \
    podman volume create $f; \
    podman volume import $f $f.tar.gz; \
done
