*This project has been created as part of the 42 curriculum by osouadi*

---
# Table of Content:
1. [Set up the environment](#Set-up-the-environment)
    - [INSTALL](#INSTALL)
    - [SECRETS](#SECRETS)
    - [CONFIGURATION](#CONFIGURATION)
    - [NGINX CONFIGURATION](#NGNIX-CONFIGURATION)

2. [Build and launch the project](#Build-and-launch-the-project)

3. [Commands to manage the containers and volumes](#Commands-to-manage-the-containers-and-volumes)

    - [Containers](#Containers)
    - [volumes](#volumes)

4. [Data storage](#Data-storage)
---
# Set up the environment:


 ### INSTALL


To set up the project from scratch, ensure that the following software is installed on your machine:

 - Docker
 - Docker Compose

Clone the repository and navigate to the project's root directory.
Finde the Makefile, replace every occurrence of osouadi with your own username. This ensures that the generated paths match your local environment.

Next, open the docker-compose.yml file and update the host paths used by the Docker volumes if you want to store persistent data in a different location.

 ### SECRETS

All passwords used by the project are stored in the secrets/ directory.

 - MYSQL_PASSWORD – Password of the MariaDB user.
 - MYSQL_ROOT_PASSWORD – Password of the MariaDB root user.
 - WORDPRESS_ADMIN_PASSWORD – Password of the WordPress administrator.
 - WORDPRESS_USER_PASSWORD – Password of the default WordPress user.

You can change any of these passwords by editing the corresponding file in the secrets/ directory.

 ### CONFIGURATION

The .env file contains the project's configuration values, including:

 - Domain name
 - Database name
 - Database username
 - WordPress administrator username
 - WordPress administrator email
 - WordPress user information
 - Other environment variables used by the services

Modify these values as needed before starting the project.

 ### NGNIX CONFIGURATION

If you want to change the port on which Nginx listens, update the Nginx configuration file (default.conf) with the desired listening port. Then, update the corresponding port mapping in the docker-compose.yml file so that the host port matches the container's listening port.

---
# Build and launch the project

You can build and launch all the services by running one of the following commands from the project's root directory:

make

or

make up

If you prefer not to use the Makefile, you can start the project directly with Docker Compose:

docker compose -f /path/to/docker-compose.yml up

# Commands to manage the containers and volumes

### Containers

The following Docker commands can be used to manage the project's containers:

 - `docker ps` – List all running containers.
 - `docker ps -a` – List all containers, including stopped ones.
 - `docker compose -f docker-compose.yml ps` – Display the status of the services defined in the Docker Compose file.
 - `docker inspect <container_name>` – Display detailed information about a container.
 - `docker start <container_name>` – Start an existing container.
 - `docker stop <container_name>` – Stop a running container.
 - `docker restart <container_name>` – Restart a container.
 - `docker run <image_name>` – Create and start a new container from an image.
 - `docker exec -it <container_name> bash` – Open an interactive shell inside a running container.
 - `docker logs <container_name>` – Display the logs of a container.

### Volumes

The following Docker commands can be used to manage Docker volumes:

 - `docker volume ls` – List all Docker volumes.
 - `docker volume inspect <volume_name>` – Display detailed information about a volume, including its mount point and driver.
 - `docker volume create <volume_name>` – Create a new Docker volume.
 - `docker volume rm <volume_name>` – Remove a Docker volume.
 - `docker volume prune` – Remove all unused Docker volumes.

---
 # Data storage


The project uses Docker named volumes to store the MariaDB database files and the WordPress files. These volumes are backed by bind mounts, which store the data in specific directories on the host machine.
Because the data is stored outside the containers, it persists even if the containers are stopped, removed, or recreated.

The storage location of these volumes is defined in the docker-compose.yml file.