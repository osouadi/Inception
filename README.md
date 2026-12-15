*This project has been created as part of the 42 curriculum by osouadi*

---
# Table of Content:
1. [Description](#Description)
2. [Instructions](#Instructions)
   - [Build](#Build)
3. [Resources](#Resources)
   - [Documentation](#Documentation)
   - [AI use](#AI-use)

---
# Description:
## Project Description

The Inception project focuses on managing applications using Docker and containerization technologies. Its main objective is to understand how Docker solves the common problem of *"it works on my machine"* by providing a consistent and reproducible execution environment. Throughout this project, we explore Docker images, containers, Dockerfiles, Docker Compose, services, volumes, and networks.

Docker is really good at saving time. It also saves computing resources when you compare it to the traditional way of virtualization. The thing with Docker is that it does not create a virtual machine that has its own operating system and kernel. Instead Docker containers use the host operating systems kernel. They still remain separate from each other.

This is a deal because containers do not have to start up a full operating system so they start really fast and they use less of the computers resources like CPU and memory and storage.

Docker is also very good at keeping information safe. You do not have to store passwords or certificates in environment variables or image files. Docker has something called Docker Secrets that lets you store information in a separate place and only brings it into the container when it is needed.

Docker also has a lot of features for networking. It uses things like namespaces to keep the networking for each container separate from the host system and from containers. There are network drivers like bridge and host and overlay that give you different ways of networking depending on what your application needs.

Docker containers also have something called volumes that lets you store data in a way that it stays even if the container is stopped or removed or recreated. The data is stored outside of the containers layer. Docker manages where the volumes are stored which makes them easy to move and back up. This is different from bind mounts which just maps a directory from the host filesystem into the container. Docker and Docker containers are really useful, for these reasons.

# Instructions:
### Build:
You can build webserv using the make command just like this:
```bash
make
```
or
```bash
make up
```
# Resources:
### Documentation:
* Official Set of Docker (Manuals, Reference): https://docs.docker.com
* Docker Deep Div pdf: https://ebooks.karbust.me/Technology/Docker%20Deep%20Dive%20-%20Nigel%20Poulton.pdf
* Youtube: https://www.youtube.com/watch?v=fBRgw5dyBd4&t=547s
* cloudflare: https://www.cloudflare.com/learning/ssl/what-happens-in-a-tls-handshake/
### AI use
* Improving the clarity and structure of the `README`.
* Searching and identifying relevant documentation and learning resources.

----
