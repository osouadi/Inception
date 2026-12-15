*This project has been created as part of the 42 curriculum by osouadi*

---
# Table of Content:
1. [Services Provided by the Stackn](#Services-Provided-bythe-Stackn)
    - [NGINX](#NGINX)
    - [WORDPRESS](#WORDPRESS)
    - [MARIADB](#MARIADB)

2. [Accessing the Website and Administration Panel](#Accessing-the-Website-and-Administration-Panel)

3. [Locate and manage credentials](#Locate-and-manage-credentials)

4. [Check that the services are running correctly](#Check-that-the-services-are-running-correctly)
---

# Services Provided bythe Stackn:

The Inception project consists of three services, each running in its own Docker container. These containers are isolated from one another and communicate through a custom Docker bridge network created by Docker Compose. Only the Nginx container is exposed to the host machine, while the WordPress and MariaDB containers are accessible only through the internal Docker network.

 ### NGINX

- Acts as the web server.
- Accepts HTTPS requests from users.
- Forwards PHP requests to WordPress through FastCGI.

 ### WORDPRESS

- Provides the website and the administration dashboard.
- Executes PHP code using PHP-FPM.
- Stores and retrieves data from MariaDB.

 ### MARIADB

- Stores WordPress data, including users, posts, comments, and settings.
- Is only accessible from the internal Docker network.

---

# Accessing the Website and Administration Panel

 To access the website, start the application by running `make`
Once all the services are running, open your web browser and navigate to https://osouadi.42.fr The WordPress home page should appear.

To access the WordPress Administration Panel, open the sample page "in the top toolbar "and locate the "your dashboard" link . Click it to open the WordPress login page.

Log in using the administrator credentials:

Username: The administrator username defined in the .env file.
Password: The administrator password stored in the secrets directory.

After successfully logging in, you will be redirected to the WordPress Administration Panel, where you can manage the website, users, posts, pages, and other settings.

---
# Locate and manage credentials

The project stores its credentials in two locations:

 - The `.env` file contains configuration values such as the domain name, database name, and usernames.
 - The `secrets/` directory contains sensitive information, including the passwords used by the different services.

To update a credential, modify the corresponding value in the `.env` file or the appropriate file in the `secrets/` directory, then recreate the containers so the changes are applied.

---

# Check that the services are running correctly

To verify that the stack is running correctly, you can use the following Docker commands.

To list the running containers:

 - `docker ps`

or, if you want to display the services managed by your Docker Compose file:

 - `docker compose -f /path/to/docker-compose.yml ps`

To access a running container for troubleshooting or inspection:

 - `docker exec -it <container_name> bash`