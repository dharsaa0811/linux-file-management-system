#!/bin/bash

while true
do
    echo "---------------------------------"
    echo "      FILE MANAGEMENT SYSTEM     "
    echo "---------------------------------"
    echo "1. Create File"
    echo "2. Delete File"
    echo "3. Rename File"
    echo "4. Move File"
    echo "5. Copy File"
    echo "6. View File Details"
    echo "7. Exit"
    echo "---------------------------------"
    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter file name to create: " filename
            touch $filename
            echo "File created successfully."
            ;;

        2)
            read -p "Enter file name to delete: " filename
            rm -i $filename
            ;;

        3)
            read -p "Enter current file name: " oldname
            read -p "Enter new file name: " newname
            mv $oldname $newname
            echo "File renamed successfully."
            ;;

        4)
            read -p "Enter file name to move: " filename
            read -p "Enter destination path: " destination
            mv $filename $destination
            echo "File moved successfully."
            ;;

        5)
            read -p "Enter file name to copy: " filename
            read -p "Enter destination path: " destination
            cp $filename $destination
            echo "File copied successfully."
            ;;

        6)
            read -p "Enter file name: " filename
            stat $filename
            ;;

        7)
            echo "Exiting..."
            break
            ;;

        *)
            echo "Invalid choice. Try again."
            ;;

    esac

done

