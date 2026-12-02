#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo rm -rf "/home/$username/"
    sudo userdel "$username"
    sudo useradd -m "$username"

    #This makes two directories for users 

sudo mkdir /home/$username/homework
sudo mkdir /home/$username/project 

done

echo "Created users and directories" 

#This adds the files to the users directory

sudo touch "/home/atanaka/homework/homework1.txt"
sudo chmod +r /home/atanaka/homework/homework1.txt 
sudo head -n 1 -- "/home/atanaka/homework/homework1.txt" | echo "My Answers" >> "/home/atanaka/homework/homework1.txt" 

echo "hard link created" 
# creating a hard link from "homework1" in the users directories 

sudo ln -s /home/atanaka/homework/homework1.txt /home/alee/homework/homework1.txt

echo "Symbolic link created"


