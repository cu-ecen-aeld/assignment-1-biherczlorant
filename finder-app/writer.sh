#!/bin/bash
if [ $# -ne 2 ]
then
    echo "Usage: $0 <writefile> <writestr>"
    exit 1
fi

writefile=$1
writestr=$2

if [ ! -d $(dirname $writefile) ]
then
    mkdir -p "$(dirname "$writefile")"
fi

if ! echo $writestr > $writefile
then
    echo "Couldn't write to $writefile"
    exit 1
fi
