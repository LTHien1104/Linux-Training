#!/bin/csh
set old_word = "$1"
set new_word = "$2"

set src = "/remote/in01home14/hienle/training"
set dst = "/remote/in01home14/hienle/training/lab6"

set files = (`find "$src" -type f -name "*.txt"`)

foreach file ($files)
    set base = `basename "$file"`
    cp "$file" "$dst/$base"
end

foreach file ($files)
    sed "s/${old_word}/${new_word}/g" "$file" >! /tmp/tmp_$$
    mv /tmp/tmp_$$ "$file"
end

echo "Complete"
