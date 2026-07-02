#!/bin/bash

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    zenity --error --title="Error" --text="Docker is not installed!"
    exit 1
fi

while true
do
    # Get Docker image name
    IMAGE=$(zenity --entry \
    --title="Docker Image Downloader" \
    --text="Enter Docker Image Name:")

    # Exit if Cancel is pressed
    [ $? -ne 0 ] && exit

    # Validate input
    if [ -z "$IMAGE" ]; then
        zenity --error --text="Image name cannot be empty!"
        continue
    fi

    # Show progress while pulling image
    (
        echo 20
        sleep 1
        docker pull "$IMAGE" >/dev/null 2>&1
        echo 100
    ) | zenity --progress \
        --title="Downloading Image" \
        --text="Pulling $IMAGE..." \
        --percentage=0 \
        --auto-close

    # Check if image exists
    if docker image inspect "$IMAGE" >/dev/null 2>&1; then

        DETAILS=$(docker images --format "Repository: {{.Repository}}\nTag: {{.Tag}}\nSize: {{.Size}}" "$IMAGE")

        zenity --info \
        --title="Image Downloaded" \
        --text="$DETAILS"

    else
        zenity --error \
        --title="Download Failed" \
        --text="Unable to download image!"
    fi

    # Ask user to continue
    zenity --question \
    --title="Continue?" \
    --text="Do you want to download another image?"

    [ $? -ne 0 ] && break
done

zenity --info --text="Thank you for using Docker Image Downloader!"
