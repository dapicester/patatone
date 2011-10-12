#!/bin/sh

destdir="../Resources"

echo "* Copying files into Resource folder ..."

for theme in "characters" "boy" "girl" "monster"; do
    for ext in "png" "plist" "xml"; do
        file="$theme.$ext"
        if [ -f $file ]; then
            cp -vi $file $destdir
        else
            echo "$file does not exists"
        fi
    done
done
echo "* done"

