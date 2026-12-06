 Day 4: Docker and Containerization
 1. Overview
This module introduced Docker and containerization as essential DevOps technologies.
I installed Docker Engine on Ubuntu running through WSL2 on Windows 11 and practised building, running and managing containers.

 2. Docker Environment
- Operating System: Ubuntu 26.04 on WSL2
- Docker Engine: 29.10.1
- Docker Compose: 5.8.1
- Docker CLI: Installed
- Container runtime: containerd

3. Docker Fundamentals
Docker Images
Images are read-only templates used to create containers.
Commands:
```bash
sudo docker images
sudo docker pull ubuntu:latest
```

 Docker Containers
Containers are running instances of Docker images.

Commands:
```bash
sudo docker ps
sudo docker ps -a
sudo docker run hello-world
sudo docker stop my-web
sudo docker start my-web
sudo docker restart my-web
sudo docker logs my-web
sudo docker inspect my-web
```
 4. Building a Web Application

Created a simple HTML website and packaged it using Nginx.

Project directory:
`Day-04/docker-web/`

### Dockerfile

```dockerfile
FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
```

### Build the image

```bash
sudo docker build -t my-first-website:v1 .
 Run the container

```bash
sudo docker run -d -p 8080:80 --name my-web my-first-website:v1
```

Accessed the application through:

`http://localhost:8080`

Result: Successfully deployed and accessed the website through the Docker container.
 5. Docker Volumes and Data Persistence

Created a Docker volume:

```bash
sudo docker volume create my-data
sudo docker volume ls
sudo docker volume inspect my-data
```

Mounted the volume inside a container:

```bash
sudo docker run -it --name volume-test -v my-data:/data ubuntu:latest bash
```

Created a test file:

```bash
echo "Docker volumes preserve my data!" > /data/test.txt
cat /data/test.txt
```

Removed the original container:

```bash
exit
sudo docker rm volume-test
```

Verified that the data survived container deletion:

bash
sudo docker run --rm -v my-data:/data ubuntu:latest cat /data/test.txt
```

Result: The original data remained available through the same Docker volume.

 6. Environment Variables

Practised passing configuration values into containers.

```bash
sudo docker run --rm -e APP_ENV=production -e APP_PORT=8080 ubuntu:latest env
```

Verified:
- APP_ENV=production
- APP_PORT=8080

Environment variables allow applications to receive configuration without hardcoding values into application files.

7. Docker Networking

Listed available Docker networks:

```bash
sudo docker network ls
```

Inspected the default bridge network:

```bash
sudo docker network inspect bridge
```

Created a custom network:

```bash
sudo docker network create devops-network
```

Created two containers on the custom network:

```bash
sudo docker run -dit --name app-server --network devops-network ubuntu:latest
sudo docker run -dit --name test-client --network devops-network ubuntu:latest
```

Tested container name resolution:

```bash
sudo docker exec test-client getent hosts app-server
sudo docker exec app-server getent hosts test-client
```

Result: Both containers successfully resolved each other's names using Docker's built-in DNS.

8. Docker Compose

Created a multi-container application using `compose.yaml`.

 compose.yaml

```yaml
services:
  web:
    image: nginx:alpine
    ports:
      - "8081:80"

  redis:
    image: redis:alpine
```

Started the application:

```bash
sudo docker compose up -d
```

Checked running services:

```bash
sudo docker compose ps
```

Viewed application logs:

```bash
sudo docker compose logs
```

Stopped and removed the Compose application:

```bash
sudo docker compose down
```

Accessed the Nginx application through:

`http://localhost:8081`

Result: Successfully deployed a multi-container application using Docker Compose.

 9. Skills Acquired

- Docker installation and configuration
- Linux-based container management
- Docker images and containers
- Writing Dockerfiles
- Building custom Docker images
- Running Nginx web applications
- Container port mapping
- Docker volume management
- Environment variable configuration
- Docker bridge networking
- Container-to-container communication
- Docker Compose orchestration

a10. Conclusion

Successfully completed practical exercises covering Docker installation, image building, container lifecycle management, data persistence, networking and multi-container application deployment.

This practical experience provides a foundation for learning CI/CD pipelines, cloud deployment and container orchestration.

Next learning module: CI/CD with GitHub Actions.

