#!/bin/bash

# import the projects directory of an oss-fuzz target
# usage: ./import_oss_fuzz.sh <project_name>

if [ "$#" -ne 1 ]; then
    echo "Usage: ./import_oss_fuzz.sh <project_name>"
    exit 1
fi

PROJECT_NAME=$1

# clone the oss-fuzz project
git clone https://github.com/google/oss-fuzz.git

rsync -ra oss-fuzz/projects/$PROJECT_NAME projects/

# cleanup
rm -rf oss-fuzz