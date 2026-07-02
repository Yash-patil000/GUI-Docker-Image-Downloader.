# GUI-Based Docker Image Downloader using Bash and Zenity


## Overview

The GUI-Based Docker Image Downloader is a Bash scripting project that uses Zenity to provide a graphical interface for downloading Docker images from Docker Hub. Users can enter an image name through a GUI, validate the input, download the image, and view image details without using Docker commands directly in the terminal.

---

## Objectives

- Provide a simple GUI for downloading Docker images.
- Validate user input before downloading.
- Display download progress.
- Show Docker image details after successful download.
- Allow users to download multiple images in one session.

---

## Features

- GUI-based interface using Zenity
- Accepts Docker image name
- Input validation
- Downloads Docker images from Docker Hub
- Displays progress bar
- Shows Repository, Tag, and Size
- Supports downloading multiple images
- User-friendly interface

---

## Requirements

- RHEL 9 / Fedora
- Docker
- Zenity
- Bash

---

## Project Files

```
GUI-Docker-Image-Downloader/
│
├── docker_downloader.sh
```

---

## How to Run

### Give execute permission

```bash
chmod +x docker_downloader.sh
```

### Run the script

```bash
sudo ./docker_downloader.sh
```

---

## Workflow

1. Check whether Docker is installed.
2. Display a Zenity input dialog.
3. Accept the Docker image name.
4. Validate the input.
5. Download the Docker image.
6. Display a progress bar.
7. Show image details (Repository, Tag, Size).
8. Ask whether to download another image.
9. Exit the application.

---

## Sample Docker Images

- ubuntu
- nginx
- alpine
- redis
- mysql
- httpd
- busybox

---

## Expected Output

- Docker image downloaded successfully.
- Image details displayed.
- Option to download another image.
- Thank-you message on exit.

---

## Technologies Used

- Bash Scripting
- Docker
- Zenity
- Linux (RHEL/Fedora)

---

## Conclusion

This project provides a simple graphical solution for downloading Docker images without using terminal commands. It combines Bash scripting, Docker, and Zenity to create a user-friendly application that simplifies Docker image management.

---

## Author

**Yash Patil**
