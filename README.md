# SWE302_practical6-terraform-docker

### Setup Process and Commands

1. **Install Required Tools**
	- Docker, Terraform, terraform-local, LocalStack, AWS CLI Local, Node.js
2. **Generate SSH Key**
	- `ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""`

    ![alt text](image.png)

3. **Start LocalStack**
	- `localstack auth set-token <YOUR_AUTH_TOKEN>`
	- `localstack start`
4. **Terraform Workflow**
	- `cd terraform-ec2`
	- `tflocal init`
	- `tflocal plan`
	- `tflocal apply`
5. **Find EC2 SSH Port**
	- `docker ps --format "table {{.Names}}\t{{.Ports}}" | grep localstack-ec2`
6. **SSH Into EC2**
	- `ssh -i ~/.ssh/id_rsa -p <SSH_PORT> root@127.0.0.1`
7. **Install Docker & Git on EC2**
	- `sudo apt update && sudo apt install -y git docker.io`
	- `sudo systemctl start docker && sudo systemctl enable docker`
	- `sudo usermod -aG docker $USER && newgrp docker`
8. **Clone Next.js App on EC2**
	- `git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git && cd YOUR_REPO`
9. **Build & Run Docker Container**
	- `docker build -t my-nextjs-app .`
	- `docker run -d -p 3000:3000 my-nextjs-app`
	- `docker images && docker ps && docker logs <container-id>`
10. **SSH Port Forwarding for Browser Access**
	 - `ssh -i ~/.ssh/id_rsa -p <SSH_PORT> -L 8080:localhost:3000 root@127.0.0.1`
	 - Open browser at `http://localhost:8080`

---

### Challenge Solution (Port Forwarding)

To access the Next.js app running inside the EC2 Docker container, use SSH local port forwarding:

```bash
ssh -i ~/.ssh/id_rsa -p <SSH_PORT> -L 8080:localhost:3000 root@127.0.0.1
```

This command forwards your local port 8080 to port 3000 inside the EC2 instance. With the SSH session open, visit `http://localhost:8080` in your browser to access the app.

---

### Architecture Diagram

Draw a diagram showing:

```
Host Machine (Browser: localhost:8080)
	|
	└─> LocalStack Container (port 4566)
			  |
			  └─> EC2 Container (SSH: random port, App: 3000)
						 |
						 └─> Docker Container (Next.js: 3000)
```

Label all port numbers and mappings. You can use draw.io or hand-draw and scan the diagram for submission.

---

### Reflection Questions & Answers

**1. Infrastructure as Code:**
Defining infrastructure in Terraform is better than manual creation because it allows version control, repeatability, automation, and reduces human error. Infrastructure can be easily shared, reviewed, and updated as code.

**2. Deployment Comparison (EC2 vs S3):**
- EC2: Full server, supports dynamic apps, more control, higher cost, more complex networking.
- S3: Static hosting only, simple, cheap, fast, but limited to static sites.

**3. Container Challenges:**
The most challenging aspect was nested container networking (LocalStack → EC2 → Docker). Port forwarding was required to access the app. Solved by using SSH local port forwarding to bridge the network layers.

**4. Production Differences:**
In production AWS, EC2 instances have real public IPs, standard AMI IDs, persistent storage, and direct access. LocalStack uses Docker containers, special AMIs, and requires port forwarding for access.

**5. Docker Benefits:**
Docker provides isolation, easy dependency management, reproducible builds, and simplifies deployment. Running Next.js in Docker avoids host-level conflicts and makes migration between environments easier.
