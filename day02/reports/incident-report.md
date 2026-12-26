# Incident Report – INC-002

## Incident title

Nginx application service unavailable.

## Incident classification

- **Priority:** P2 – High (simulated)
- **Category:** Application availability
- **Assigned team:** DevOps Engineering
- **Affected service:** Nginx web server

## Environment

- Operating system: Ubuntu Linux
- Infrastructure: Windows Subsystem for Linux (WSL2)
- Application: Nginx
- Protocol: HTTP
- Application port: 80
- Environment type: Local training environment

## Business impact

The Nginx web server became unavailable, preventing simulated users from accessing the application through HTTP.

In a production environment, a similar incident could result in service downtime, interrupted business operations and reduced customer satisfaction.

No actual customers were affected during this training exercise.

## Symptoms

- HTTP requests to localhost failed.
- The Nginx service was inactive.
- No Nginx process was listening on port 80.
- The application health check failed.

## Investigation

### 1. HTTP connectivity

Command executed:

`curl -I --max-time 5 http://localhost`

Observation: The HTTP connection failed because the Nginx service was unavailable.

### 2. CPU utilization

Commands executed:

`top -bn1`

`uptime`

Observation:
- CPU utilization: 
- Load average:0.00,0.00,0.00

### 3. Memory utilization

Command executed:

`free -h`

Observation:
- Total memory: 7.6 Gi
- Used memory: 482 Mi
- Available memory: 7.2 Gi

### 4. Disk utilization

Command executed:

`df -h /`

Observation:
- Total disk capacity: 1007G
- Used disk space: 1.8G
- Disk utilization: 1%

### 5. Port availability

Command executed:

`sudo ss -ltnp 'sport = :80'`

Observation: During the simulated outage, no Nginx process was listening on port 80.

### 6. Nginx service status

Command executed:

`systemctl status nginx --no-pager`

Observation: The Nginx service was inactive (dead).

### 7. System log analysis

Command executed:

`sudo journalctl -u nginx -n 30 --no-pager`

Observation: The system journal recorded the Nginx service stopping.

Relevant log entries:

Dec 26 18:34:58 Manas systemd[1]: Starting nginx.service - A high performance web server and a reverse proxy server...
Dec 26 18:34:58 Manas systemd[1]: Started nginx.service - A high performance web server and a reverse proxy server.
Dec 26 18:36:38 Manas systemd[1]: Stopping nginx.service - A high performance web server and a reverse proxy server...
Dec 26 18:36:43 Manas systemd[1]: nginx.service: Deactivated successfully.
Dec 26 18:36:43 Manas systemd[1]: Stopped nginx.service - A high performance web server and a reverse proxy server.
Dec 26 18:42:10 Manas systemd[1]: nginx.service: Unit cannot be reloaded because it is inactive.
Dec 26 18:43:13 Manas systemd[1]: Starting nginx.service - A high performance web server and a reverse proxy server...
Dec 26 18:43:13 Manas systemd[1]: Started nginx.service - A high performance web server and a reverse proxy server.
Dec 26 18:43:21 Manas systemd[1]: Reloading nginx.service - A high performance web server and a reverse proxy server...
Dec 26 18:43:21 Manas nginx[2213]: 2026/12/26 18:43:21 [notice] 2213#2213: signal process started
Dec 26 18:43:21 Manas systemd[1]: Reloaded nginx.service - A high performance web server and a reverse proxy server.
Dec 26 18:43:48 Manas systemd[1]: Stopping nginx.service - A high performance web server and a reverse proxy server...
Dec 26 18:43:48 Manas systemd[1]: nginx.service: Deactivated successfully.
Dec 26 18:43:48 Manas systemd[1]: Stopped nginx.service - A high performance web server and a reverse proxy server.
Dec 26 18:58:09 Manas systemd[1]: Starting nginx.service - A high performance web server and a reverse proxy server...
Dec 26 18:58:10 Manas systemd[1]: Started nginx.service - A high performance web server and a reverse proxy server.
Dec 26 19:01:56 Manas systemd[1]: Stopping nginx.service - A high performance web server and a reverse proxy server...
Dec 26 19:01:56 Manas systemd[1]: nginx.service: Deactivated successfully.
Dec 26 19:01:56 Manas systemd[1]: Stopped nginx.service - A high performance web server and a reverse proxy server.

## Root cause

The application outage was caused by the intentional shutdown of the Nginx service during the simulated incident.

The following command triggered the outage:

`sudo systemctl stop nginx`

As a result, Nginx stopped accepting HTTP connections on port 80.

## Resolution

The following corrective actions were performed:

1. Validated the Nginx configuration using:

   `sudo nginx -t`

2. Restored the Nginx service using:

   `sudo systemctl start nginx`

3. Verified the service status using:

   `systemctl is-active nginx`

4. Verified that Nginx was listening on port 80 using:

   `sudo ss -ltnp 'sport = :80'`

5. Verified HTTP connectivity using:

   `curl -I http://localhost`

6. Generated a server health report using:

   `bash scripts/server-health.sh > reports/health-report.txt`

## Verification

| Verification parameter | Expected result after recovery |
|---|---|
| Nginx service status | Active (running) |
| Port 80 | Listening |
| HTTP response code | 200 OK |
| Application availability | Restored |
| HTTP health check | Successful |
| Server health report | Generated |

Actual verification results: [Confirm that the expected results were observed.]

## Preventive actions

- Implement automated application health checks.
- Configure service availability alerts.
- Monitor CPU, memory and disk utilization.
- Validate Nginx configuration before deployments.
- Configure appropriate service restart policies for unexpected failures.
- Implement centralized logging and monitoring.
- Restrict unauthorized service management operations.
- Maintain documented incident recovery procedures.

## Lessons learned

- Verify application availability before applying corrective actions.
- Check system resources, processes, listening ports and service status systematically.
- Analyze system logs to identify the root cause.
- Validate configuration before restarting services.
- Verify application recovery after implementing corrective actions.
- Document incidents for future troubleshooting and knowledge sharing.

## Incident status

Resolved — subject to successful verification of the service and HTTP health check.

## Supporting artifacts

- scripts/server-health.sh
- scripts/disk-alert.sh
- reports/health-report.txt
- reports/incident-report.md
