# end-to-end-devops-automation
A beginner-friendly end-to-end DevOps automation and monitoring project using Docker, AWS, Terraform and GitHub Actions.

## AWS EC2 Deployment with Docker and Nginx

Deployed the Flask application on an AWS EC2 Ubuntu server using Docker and configured Nginx as a reverse proxy.

### Deployment Architecture

Browser → Nginx (Port 80) → Gunicorn (Port 5000) → Flask Application

### Technologies Used
- AWS EC2 (Ubuntu 26.04 LTS)
- Docker
- Python Flask
- Gunicorn
- Nginx
- Linux

### Deployment Steps
1. Launched an Ubuntu EC2 instance on AWS.
2. Installed Docker Engine and Git.
3. Cloned the project repository onto the EC2 instance.
4. Built the Docker image using the project Dockerfile.
5. Started the Flask application in a Docker container.
6. Installed and configured Nginx as a reverse proxy.
7. Forwarded incoming HTTP requests from port 80 to the application on port 5000.
8. Tested the application and health-check endpoint through the public EC2 IP.

### Security Configuration
- SSH (Port 22): Restricted to My IP.
- HTTP (Port 80): Allowed for public access.
- Application Port (5000): Not publicly accessible through the AWS Security Group.

### Testing
- Homepage: `http://<EC2-PUBLIC-IP>/`
- Health Check: `http://<EC2-PUBLIC-IP>/health`

Both endpoints returned successful responses after deployment.

**Note:** HTTPS configuration and automated deployment are planned as future improvements.
