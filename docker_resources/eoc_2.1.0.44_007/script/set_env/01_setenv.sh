#!/bin/bash 
TODAY=`date +%Y%m%d`
cp ~/.bash_profile ~/.bash_profile_$TODAY
cat pdb_env.sh >> ~/.bash_profile
echo ""
echo ". ~/.bash_profile"
