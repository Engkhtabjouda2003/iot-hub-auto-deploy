# Automating the IoT Monitoring Hub

A Bash-based automation project that prepares a Linux server to host a basic IoT Monitoring Hub dashboard using Nginx, UFW, and structured user and permission management.

## Project Overview

This project automates the initial server configuration and deployment of a basic IoT Hub dashboard. Instead of performing each setup operation manually, a single Bash script executes the required deployment steps.

The project was developed as a final project for the **Operating Systems for Intelligent Systems** course.

## Key Features

- **Automated User Management:** Creates a dedicated administrative group and user.
- **Directory Management:** Creates the project directory with appropriate ownership and permissions.
- **Web Server Installation:** Updates package repositories and installs Nginx.
- **Firewall Configuration:** Configures UFW to deny incoming traffic by default while allowing SSH and HTTP connections.
- **Dashboard Deployment:** Creates a basic HTML dashboard and configures Nginx to serve it.
- **Service Management:** Enables and restarts the Nginx service.
- **Deployment Verification:** Checks whether the Nginx process is running and displays the deployment status.

## Technologies Used

| Technology | Purpose |
|---|---|
| Bash | Deployment automation |
| Linux | Server environment |
| Nginx | Web server |
| UFW | Firewall management |
| HTML | Dashboard interface |
| SSH | Remote server administration |

## Project Structure

```text
iot-hub-auto-deploy/
├── README.md
├── deploy_hub.sh
└── FinalProject 1.pdf
```

## Deployment Process

The deployment script performs the following operations:

1. Enables immediate termination when a command fails.
2. Creates the `hub_admins` group and `iot_admin` user.
3. Creates `/srv/iot_hub` and configures its permissions.
4. Updates package repositories and installs Nginx.
5. Configures UFW firewall rules.
6. Generates the dashboard HTML page.
7. Updates the default Nginx document root.
8. Enables and restarts the Nginx service.
9. Verifies that the Nginx process is running.

## Requirements

- A Debian-based Linux distribution such as Ubuntu.
- Root privileges or sudo access.
- Internet connectivity for package installation.
- Bash shell.
- UFW firewall management utility.

## How to Run

Clone the repository:

```bash
git clone https://github.com/Engkhtabjouda2003/iot-hub-auto-deploy.git
```

Navigate to the project directory:

```bash
cd iot-hub-auto-deploy
```

Make the script executable:

```bash
chmod +x deploy_hub.sh
```

Execute the deployment script:

```bash
sudo ./deploy_hub.sh
```

## Verification

After deployment, verify the web server response using:

```bash
curl http://localhost
```

Expected dashboard output:

```html
<h1>IoT Hub Dashboard - System Normal</h1>
```

You can also access the dashboard through a browser using the server's IP address:

```text
http://SERVER_IP
```

## Security Configuration

The deployment script applies the following basic firewall policy:

- Deny incoming connections by default.
- Allow SSH traffic on TCP port 22.
- Allow HTTP traffic on TCP port 80.

**Note:** This project demonstrates foundational server deployment and security configuration. The current dashboard is a static HTML page and does not yet collect or process real IoT sensor data. HTTPS and application-level authentication are not included.

The script is intended for an initial deployment environment. Because it creates fixed system users and groups, it may require adjustments before being executed again on an already configured server.

## Project Outcome

The project demonstrates how Bash scripting can simplify Linux server administration, automate repetitive configuration tasks, and establish a basic web environment for an IoT monitoring dashboard.

---

**Developed as an academic project in Operating Systems for Intelligent Systems.**
