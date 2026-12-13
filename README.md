# Linux Production Server Management & Automation

A hands-on Linux System Administration project using Ubuntu Linux on AWS EC2. This project demonstrates practical Linux administration, server monitoring, security, troubleshooting, Bash scripting, backup management, and automation.

---

## 1. Project Overview

Linux servers require regular administration, security monitoring, resource management, backup management, and troubleshooting.

The objective of this project is to understand and perform these activities through practical tasks on an AWS EC2 Ubuntu server.

This project starts with basic Linux server verification and gradually covers system administration and automation.

### Project Objectives

- Understand Linux server administration.
- Create and manage Linux users and groups.
- Configure file permissions and ownership.
- Understand sudo and privilege management.
- Monitor processes and system resources.
- Analyze Linux system and authentication logs.
- Manage disk space and storage.
- Understand Linux networking and DNS.
- Check SSH security configurations.
- Create and verify backups.
- Automate tasks using Bash scripts and Cron.

---

## 2. Environment and Technologies

| Component | Details |
|---|---|
| Cloud Platform | AWS EC2 |
| Operating System | Ubuntu Linux |
| Server Hostname | web-server |
| Default User | ubuntu |
| Shell | Bash |
| Version Control | Git |
| Repository | GitHub |
| Scripting | Bash Shell Scripting |
| Web Server | Nginx |
| Backup Tool | tar |
| Scheduler | Cron |

---

## 3. Project Architecture

The project is divided into different Linux administration modules.

1. Server Verification
2. Project Setup and Directory Structure
3. User and Group Management
4. File Permissions and Ownership
5. Sudo and Privilege Management
6. Process Management and Monitoring
7. System Log Management
8. Disk and Storage Management
9. Network Configuration and Troubleshooting
10. SSH Security
11. Backup Management
12. Bash Scripting and Cron Automation

---

# 4. Implementation – Step by Step

## Task 1: Linux Server Verification

### What is Server Verification?

Server verification means checking the basic information and current status of a Linux server.

Before performing administration tasks, we should understand which server we are connected to and which user is currently logged in.

### Why is it important?

- To identify the correct server.
- To verify the logged-in user.
- To check the operating system.
- To understand the server environment.

### Commands

```bash
whoami
```
Displays the currently logged-in username.

```bash
hostname
```
Displays the server hostname.

```bash
hostnamectl
```
Displays detailed hostname and operating system information.

```bash
uname -a
```
Displays kernel and system information.

```bash
cat /etc/os-release
```
Displays Linux distribution details.

### Screenshot

![Server Verification](screenshots/01-server-verification.png)

---

## Task 2: Project Setup and Directory Structure

### What is Project Setup?

Project setup means creating an organized directory structure to manage Linux administration scripts, configurations, monitoring information, backups, and troubleshooting documentation.

### Why is it important?

A proper directory structure makes project files easier to manage, maintain, and understand.

### Commands

```bash
mkdir -p linux-production-server-management
```
Creates the main project directory.

```bash
mkdir -p application architecture backup configs/nginx configs/ssh monitoring screenshots scripts troubleshooting
```
Creates the required project directories.

```bash
ls -R
```
Displays the directory structure recursively.

```bash
mkdir -p
```
Creates directories, including parent directories when required.

### Project Setup Automation

A Bash script was created to automate the project directory setup.

### Screenshot

![Project Setup](screenshots/02-setup-project.png)

![Project Structure](screenshots/03-project-structure-automation.png)

![Script Organization](screenshots/04-automation-script-organization.png)

![Project Documentation](screenshots/05-project-readme-documentation.png)

---

## Task 3: Linux User and Group Management

### What is a Linux User?

A user is an account that allows someone or a service to access and use a Linux system.

### What is a Linux Group?

A group is a collection of users. Groups help administrators manage permissions for multiple users.

### Why is User and Group Management important?

- To control server access.
- To assign responsibilities.
- To manage permissions.
- To improve security.

### Groups Created

| Group | Purpose |
|---|---|
| devteam | Development team |
| supportteam | Support team |
| admteam | Administration team |

### Users Created

| User | Group Assignment |
|---|---|
| devuser | devteam |
| supportuser | supportteam |
| adminuser | admteam |

### Commands

```bash
sudo groupadd devteam
```
Creates a group named devteam.

```bash
sudo groupadd supportteam
```
Creates a group named supportteam.

```bash
sudo groupadd admteam
```
Creates a group named admteam.

```bash
sudo useradd -m devuser
```
Creates a user and its home directory.

```bash
sudo usermod -aG devteam devuser
```
Adds devuser to the devteam supplementary group.

```bash
id devuser
```
Displays user ID and group membership.

```bash
getent group devteam
```
Displays group information.

```bash
cat /etc/passwd
```
Displays user account entries.

```bash
cat /etc/group
```
Displays group entries.

### Important Command Explanation

- `sudo` – Executes a command with administrative privileges.
- `useradd` – Creates a user.
- `groupadd` – Creates a group.
- `usermod` – Modifies an existing user.
- `-m` – Creates the user's home directory.
- `-aG` – Adds the user to supplementary groups without replacing existing supplementary memberships.
- `id` – Displays user and group IDs.

### Screenshots

![Group Creation](screenshots/06-linux-group-creation-and-verification.png)

![User Creation](screenshots/07-linux-users-creation-and-verification.png)

![User Group Assignment](screenshots/08-linux-user-group-assignment-and-verification.png)

---

## Task 4: Linux Password Management

### What is Password Management?

Password management involves checking and controlling user password status.

Linux administrators should verify whether user accounts have passwords configured or are locked.

### Commands

```bash
sudo passwd -S devuser
```
Checks the password status of devuser.

```bash
sudo passwd -S supportuser
```
Checks the password status of supportuser.

```bash
sudo passwd -S adminuser
```
Checks the password status of adminuser.

### Understanding Password Status

| Status | Meaning |
|---|---|
| P | Password is set |
| L | Password is locked |
| NP | No password |

Note: Password status checking does not display the actual password.

### Screenshot

![Password Status](screenshots/09-linux-user-password-status-check.png)

---

## Task 5: Linux File Permissions and Ownership

### What are Linux File Permissions?

Linux permissions control who can read, write, or execute a file or directory.

Linux has three permission categories:

- User (Owner)
- Group
- Others

### Permission Types

| Permission | Meaning | Numeric Value |
|---|---|---|
| Read (r) | Read a file | 4 |
| Write (w) | Modify a file | 2 |
| Execute (x) | Execute a file | 1 |

### Understanding chmod

`chmod` is used to change file and directory permissions.

Example:

```bash
chmod 755 permissions-demo.txt
```

Explanation:

- Owner: Read, Write, Execute
- Group: Read, Execute
- Others: Read, Execute

### Understanding chown

`chown` changes file ownership.

```bash
sudo chown devuser permissions-demo.txt
```

Changes the file owner to devuser.

### Understanding chgrp

`chgrp` changes the group ownership.

```bash
sudo chgrp devteam permissions-demo.txt
```

Changes the group owner to devteam.

### Understanding umask

`umask` controls the default permissions assigned to newly created files and directories.

```bash
umask
```

Displays the current umask value.

```bash
umask 0002
```

Sets the umask value for the current shell session.

### Screenshots

![File Permissions](screenshots/10-linux-file-permissions-chmod.png)

![File Ownership](screenshots/11-linux-file-owner-and-group-management.png)

![Umask](screenshots/12-linux-umask-default-permissions.png)

---

## Task 6: Sudo and Privilege Management

### What is Sudo?

Sudo allows an authorized user to execute commands with administrative privileges.

### Why is Sudo important?

- Controls administrative access.
- Prevents unnecessary root access.
- Improves server security.
- Helps administrators manage permissions.

### Commands

```bash
sudo -l
```
Displays the sudo privileges available to the current user.

```bash
groups ubuntu
```
Displays the groups associated with ubuntu.

```bash
sudo visudo -c
```
Checks sudoers configuration syntax.

```bash
sudo grep 'sudo' /var/log/auth.log | tail -n 10
```
Displays recent sudo-related authentication log entries.

### Important

The sudoers file should be edited carefully. Always use `visudo` to validate configuration syntax.

### Screenshots

![Sudo Management](screenshots/13-linux-sudo-and-privilege-management-basics.png)

![Sudo Logs](screenshots/14-linux-sudo-logs-and-troubleshooting.png)

---

## Task 7: Linux Process Management and Monitoring

### What is a Process?

A process is a running instance of a program.

Linux administrators monitor processes to understand CPU usage, memory usage, and application activity.

### Commands

```bash
ps aux
```
Displays running processes.

```bash
ps aux --sort=-%cpu | head
```
Displays processes using the highest CPU resources.

```bash
top
```
Displays live process and resource information.

```bash
free -h
```
Displays RAM and memory usage in human-readable format.

```bash
df -h
```
Displays filesystem disk usage.

```bash
pgrep nginx
```
Searches for processes matching nginx.

```bash
kill PID
```
Sends a termination signal to the specified process ID.

Replace `PID` with the actual process ID.

### Why is Process Monitoring important?

- To identify high CPU usage.
- To monitor memory consumption.
- To identify unwanted processes.
- To troubleshoot performance problems.

### Screenshots

![Process Monitoring](screenshots/15-linux-process-and-ssh-monitoring.png)

![Live Process Monitoring](screenshots/16-linux-live-process-monitoring-top.png)

![Process Management](screenshots/17-linux-process-management-and-monitoring.png)

![Memory and Disk Monitoring](screenshots/18-linux-memory-and-disk-usage-monitoring.png)

---

## Task 8: Linux System Log Management

### What are Linux Logs?

Logs are records of events generated by the operating system and applications.

They help administrators identify errors, authentication attempts, warnings, and system activity.

### Important Log Files

| Log File | Purpose |
|---|---|
| /var/log/syslog | General system logs |
| /var/log/auth.log | Authentication and authorization logs |
| /var/log/kern.log | Kernel-related logs |
| /var/log/wtmp | Login history records |

### Commands

```bash
sudo tail -n 20 /var/log/syslog
```
Displays the last 20 lines of system logs.

```bash
sudo tail -f /var/log/syslog
```
Continuously monitors new system log entries.

```bash
sudo grep 'sudo' /var/log/auth.log | tail -n 10
```
Searches for recent sudo-related events.

```bash
sudo dmesg | tail -n 20
```
Displays recent kernel messages.

```bash
uptime -s
```
Displays the system boot time.

```bash
w
```
Displays currently logged-in users and their activity.

### Why is Log Management important?

- Troubleshooting system errors.
- Monitoring login activity.
- Identifying authentication problems.
- Understanding system events.
- Investigating server issues.

### Screenshots

![System Log Monitoring](screenshots/19-linux-system-log-error-monitoring.png)

![Authentication Logs](screenshots/20-linux-warning-and-authentication-log-monitoring.png)

![SSH Login Monitoring](screenshots/21-linux-ssh-login-and-authentication-monitoring.png)

![Boot and Kernel Logs](screenshots/22-linux-boot-time-and-kernel-log-monitoring.png)

---

## Task 9: Linux Disk and Storage Management

### What is Disk Management?

Disk management involves checking available storage, filesystem usage, partitions, mounted filesystems, and disk activity.

### Why is Disk Monitoring important?

- To prevent disk space exhaustion.
- To identify large directories.
- To monitor inode usage.
- To understand filesystem structure.
- To troubleshoot storage-related problems.

### Commands

```bash
lsblk
```
Displays block devices and disk partitions.

```bash
df -h
```
Displays filesystem disk usage.

```bash
df -i
```
Displays inode usage.

```bash
sudo du -sh /var/log
```
Displays the total size of the log directory.

```bash
sudo du -h --max-depth=1 /var
```
Displays the size of directories inside /var.

```bash
sudo du -sh /tmp
```
Displays the total size of the temporary directory.

```bash
mount
```
Displays mounted filesystems.

```bash
findmnt
```
Displays mounted filesystem information.

### Important Concepts

**Disk Space:** The amount of storage available on a filesystem.

**Inodes:** Data structures used by Linux filesystems to store file metadata.

**Mount Point:** A directory where a filesystem is attached and made accessible.

**Block Device:** A device that stores or transfers data in blocks, such as a disk.

### Screenshots

![Disk Usage](screenshots/23-linux-disk-inode-directory-and-temp-usage.png)

![Disk Partitions](screenshots/23-linux-disk-partition-space-and-log-usage.png)

![Mounted Filesystems](screenshots/24-linux-mounted-filesystems-and-filesystem-types.png)

![Block Devices](screenshots/25-linux-block-device-and-disk-io-monitoring.png)

---

## Task 10: Linux Networking and Troubleshooting

### What is Linux Networking?

Linux networking allows servers to communicate with other systems through IP addresses, network interfaces, routing, DNS, and network ports.

### Important Networking Concepts

| Concept | Meaning |
|---|---|
| IP Address | Identifies a device on a network |
| Network Interface | Connects the system to a network |
| Routing Table | Determines where network traffic goes |
| DNS | Converts domain names into IP addresses |
| Port | Identifies a network service |
| Connectivity | Ability to communicate with another system |

### Commands

```bash
ip addr
```
Displays IP addresses and network interfaces.

```bash
ip route
```
Displays the routing table.

```bash
ip link
```
Displays network interface status.

```bash
cat /etc/resolv.conf
```
Displays DNS resolver configuration.

```bash
getent hosts google.com
```
Checks hostname resolution.

```bash
ping -c 4 google.com
```
Tests network connectivity using four ICMP requests.

```bash
ip -s link
```
Displays network interface statistics.

```bash
sudo ss -tulnp
```
Displays listening TCP/UDP ports and associated processes.

### Nginx Troubleshooting

Nginx is a web server that can also work as a reverse proxy.

A reverse proxy forwards client requests to backend services.

During troubleshooting, we checked Nginx service status, listening ports, and backend connectivity.

### Useful Commands

```bash
sudo systemctl status nginx
```
Checks Nginx service status.

```bash
sudo nginx -t
```
Checks Nginx configuration syntax.

```bash
curl -I http://localhost
```
Checks the HTTP response headers from localhost.

```bash
sudo ss -tulnp
```
Checks listening network ports.

### Understanding HTTP 502

HTTP 502 Bad Gateway can occur when a reverse proxy cannot receive a valid response from its upstream backend.

Troubleshooting includes checking:

- Nginx status.
- Backend service availability.
- Upstream address and port.
- Application logs.
- Network connectivity.

### Screenshots

![IP and Routing](screenshots/26-linux-ip-address-interface-and-routing-table.png)

![DNS Configuration](screenshots/27-linux-dns-configuration-and-resolution.png)

![Network Connectivity](screenshots/28-linux-network-connectivity-and-interface-statistics.png)

![Port and Nginx Troubleshooting](screenshots/29-linux-network-port-and-nginx-troubleshooting.png)

![Backend Troubleshooting](screenshots/30-linux-backend-connectivity-and-502-troubleshooting.png)

---

## Task 11: SSH Security and Login Monitoring

### What is SSH?

SSH stands for Secure Shell. It provides an encrypted connection to remotely access and manage Linux servers.

### Why is SSH Security important?

- Protects remote server access.
- Helps prevent unauthorized login attempts.
- Provides secure authentication.
- Allows administrators to monitor access.

### Important SSH Configuration

SSH server configuration is generally stored in:

```bash
/etc/ssh/sshd_config
```

### Commands

```bash
sudo systemctl status ssh
```
Checks SSH service status.

```bash
sudo grep -E '^(PasswordAuthentication|PermitRootLogin|PubkeyAuthentication|Port)' /etc/ssh/sshd_config
```
Checks important SSH configuration entries.

```bash
sudo grep 'sshd' /var/log/auth.log | tail -n 20
```
Displays recent SSH authentication log entries.

```bash
sudo ss -tulnp | grep ':22'
```
Checks whether an SSH service is listening on port 22.

### Important SSH Settings

| Setting | Purpose |
|---|---|
| PasswordAuthentication | Controls password-based authentication |
| PermitRootLogin | Controls direct root login |
| PubkeyAuthentication | Controls public-key authentication |
| Port | Defines the SSH listening port |

### SSH Best Practices

- Use SSH key-based authentication.
- Avoid unnecessary root access.
- Monitor authentication logs.
- Protect private SSH keys.
- Use appropriate file permissions.

### Screenshots

![SSH Service](screenshots/31-linux-ssh-service-status-and-login-monitoring.png)

![SSH Authentication](screenshots/32-linux-ssh-security-configuration-and-authentication-logs.png)

![SSH Security Configuration](screenshots/33-linux-ssh-security-and-login-configuration-check.png)

---

## Task 12: Linux Backup Management

### What is Backup?

A backup is a separate copy of important files and directories that can be used for recovery when the original data is lost or damaged.

### Why is Backup important?

- Protects important project files.
- Helps recover data.
- Supports disaster recovery.
- Prevents permanent data loss.

### Manual Backup Using tar

The `tar` command is used to create and extract archive files.

```bash
tar -czf backup/project-backup.tar.gz .
```

Creates a compressed archive of the current directory.

### Command Explanation

- `tar` – Archive utility.
- `-c` – Create a new archive.
- `-z` – Compress using gzip.
- `-f` – Specify archive filename.
- `.` – Current directory.

### Backup Verification

```bash
ls -lh backup/
```
Displays backup files and their sizes.

```bash
tar -tzf backup/project-backup.tar.gz
```
Lists the contents of a compressed archive.

```bash
gzip -t backup/project-backup.tar.gz
```
Tests gzip archive integrity.

### Automated Backup Script

A Bash script was created to automate project backup creation.

The backup script helps reduce repetitive manual work.

### Screenshots

![Manual Backup](screenshots/34-linux-manual-backup-creation-and-verification.png)

![Backup Verification](screenshots/35-linux-manual-backup-creation-and-verification.png)

![Backup Script](screenshots/36-linux-bash-backup-script-creation-and-execution.png)

---

## Task 13: Cron Job Scheduling and Automation

### What is Cron?

Cron is a Linux scheduling service used to execute commands or scripts automatically at specified times.

A Cron job can automate repetitive administrative tasks such as backups and maintenance.

### Why is Cron important?

- Automates repetitive tasks.
- Reduces manual work.
- Helps schedule backups.
- Improves administration efficiency.

### Cron Configuration

```bash
crontab -e
```
Opens the current user's Cron configuration.

```bash
crontab -l
```
Displays scheduled Cron jobs.

### Cron Syntax

```text
* * * * * command
```

The five fields represent:

| Field | Meaning |
|---|---|
| 1 | Minute |
| 2 | Hour |
| 3 | Day of Month |
| 4 | Month |
| 5 | Day of Week |

Example:

```text
*/5 * * * * /path/to/backup.sh
```

Runs the script every five minutes.

### Cron Job Verification

After scheduling a task, verify that the job executes successfully and that the expected backup file is created.

### Screenshots

![Cron Configuration](screenshots/36-linux-cron-job-configuration-and-cleanup.png)

![Scheduled Backup](screenshots/37-linux-cron-job-scheduled-backup-verification.png)

![Automatic Backup](screenshots/38-linux-cron-automatic-backup-execution-and-verification.png)

---

# 5. Bash Scripts

Bash scripting helps automate repetitive Linux administration tasks.

The following scripts were created as part of this project.

| Script | Description |
|---|---|
| setup-project.sh | Creates project directory structure |
| addgrp.sh | Creates Linux groups |
| adduser.sh | Creates Linux users |
| assignuser.sh | Assigns users to groups |
| password-check.sh | Checks user password status |
| backup.sh | Creates project backups |

### Script Execution

```bash
chmod +x scripts/backup.sh
```

Makes the script executable.

```bash
./scripts/backup.sh
```

Executes the backup script.

---

# 6. Project Directory Structure

```text
linux-production-server-management/
│
├── README.md
├── application/
├── architecture/
├── backup/
├── configs/
│   ├── nginx/
│   └── ssh/
├── monitoring/
├── permissions-demo.txt
├── screenshots/
├── scripts/
│   ├── addgrp.sh
│   ├── adduser.sh
│   ├── assignuser.sh
│   ├── backup.sh
│   ├── password-check.sh
│   └── setup-project.sh
├── troubleshooting/
└── unmask.txt
```

---

# 7. Implementation Status

| Task | Status |
|---|---|
| Server verification | Completed |
| Project directory setup | Completed |
| User and group management | Completed |
| Password status checking | Completed |
| File permissions and ownership | Completed |
| Sudo and privilege management | Completed |
| Process management | Completed |
| System log management | Completed |
| Disk and storage management | Completed |
| Network troubleshooting | Completed |
| SSH security checks | Completed |
| Manual backup creation | Completed |
| Bash backup automation | Completed |
| Backup verification | Completed |
| Cron job scheduling | Completed |

---

# 8. Key Learnings

Through this hands-on project, I gained practical experience in:

- Linux command-line administration.
- User and group management.
- File permissions and ownership.
- Sudo privileges and access control.
- Process and resource monitoring.
- System and authentication log analysis.
- Disk space and inode monitoring.
- Network interfaces, routing, and DNS.
- Nginx and backend troubleshooting.
- SSH security and authentication.
- Manual and automated backups.
- Bash scripting.
- Cron job scheduling.
- Git and GitHub project management.

---

# 9. Conclusion

This project provided practical experience in Linux server administration using an Ubuntu EC2 instance.

It helped me understand how Linux administrators manage users, permissions, system resources, logs, networking, SSH security, backups, and automation.

The project is part of my continuous learning journey toward becoming a DevOps Engineer.

---

## Author

**Rohit Tingane**

IT Operations | Linux | AWS | Docker | Git & GitHub | DevOps Learning

GitHub Repository: [linux-production-server-management](https://github.com/rohittingane/linux-production-server-management)
