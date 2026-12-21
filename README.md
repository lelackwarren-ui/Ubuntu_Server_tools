<div align="center">

# 💻 UBUNTU SERVER TOOLS

### A collection of command-line tools for Ubuntu system administration.

**Monitor · Manage · Analyze · Secure**

<br>

![Ubuntu](https://img.shields.io/badge/Ubuntu-Server-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-Shell-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-System-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Git](https://img.shields.io/badge/Git-Version_Control-F05032?style=for-the-badge&logo=git&logoColor=white)

<br>

![Version](https://img.shields.io/badge/Version-1.0-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Ubuntu-orange?style=flat-square)
![Status](https://img.shields.io/badge/Status-Development-yellow?style=flat-square)

</div>

---

## 📌 Overview

**W-Tech Server Tools** is a collection of Bash command-line utilities designed to simplify everyday system administration tasks on Ubuntu.

The project brings together several tools in one environment, allowing users to monitor system resources, inspect network information, manage services, analyze storage and perform basic security checks.

The objective is to provide a practical and accessible command-line environment for Linux users, students and system administrators.

---

## ✨ Features

<table>
<tr>
<td width="50%">

### 🖥️ System Monitoring

- System dashboard
- CPU monitoring
- RAM monitoring
- Disk usage analysis
- Process management

</td>
<td width="50%">

### 🌐 Network Tools

- Network information
- Local network scanner
- Open port inspection
- DNS lookup
- Network interface information

</td>
</tr>

<tr>
<td width="50%">

### 🔐 Security

- Basic security audit
- SSH information
- Firewall management
- Failed login inspection
- Security configuration checks

</td>
<td width="50%">

### ⚙️ Administration

- System service management
- User information
- Package updates
- System log viewer
- Service status inspection

</td>
</tr>

<tr>
<td width="50%">

### 💾 Storage

- Storage analysis
- Backup management
- Large file detection
- Disk information

</td>
<td width="50%">

### 🎨 Terminal Environment

- Custom terminal colors
- Command aliases
- Custom prompt
- Centralized commands
- Automatic installation

</td>
</tr>
</table>

---

## 📂 Project Structure

```text
W-Tech-Server-Tools/
│
├── installer.sh
├── uninstall.sh
│
├── config/
│   ├── colors.sh
│   ├── aliases.sh
│   └── prompt.sh
│
├── tools/
│   ├── system/
│   │   ├── dashboard.sh
│   │   ├── cpu.sh
│   │   ├── ram.sh
│   │   ├── disk.sh
│   │   └── process.sh
│   │
│   ├── network/
│   │   ├── network.sh
│   │   ├── scanner.sh
│   │   ├── ports.sh
│   │   └── dns.sh
│   │
│   ├── security/
│   │   ├── audit.sh
│   │   ├── ssh.sh
│   │   └── firewall.sh
│   │
│   ├── administration/
│   │   ├── services.sh
│   │   ├── users.sh
│   │   ├── updates.sh
│   │   └── logs.sh
│   │
│   └── storage/
│       ├── backup.sh
│       ├── storage.sh
│       └── large-files.sh
│
├── docs/
│   ├── INSTALLATION.md
│   ├── COMMANDS.md
│   └── CONFIGURATION.md
│
└── README.md
```

---

## 🚀 Installation

### Requirements

Before installing, make sure your system has:

- Ubuntu Desktop or Ubuntu Server
- Bash
- Git
- Basic Linux command-line utilities

Some features require additional packages or administrator privileges.

### 1. Clone the repository

```bash
git clone https://github.com/lelackwarren-ui/W-Tech-Server-Tools.git
```

### 2. Enter the project directory

```bash
cd W-Tech-Server-Tools
```

### 3. Give execution permissions

```bash
chmod +x installer.sh uninstall.sh
```

### 4. Run the installer

```bash
./installer.sh
```

### 5. Reload the terminal configuration

```bash
source ~/.bashrc
```

The installation script configures the W-Tech environment and makes the available tools accessible from the terminal.

---

## ⌨️ Commands

### System

| Command | Description |
|---|---|
| `wdashboard` | Display the system dashboard |
| `wcpu` | Display CPU information |
| `wram` | Display RAM usage |
| `wdisk` | Display disk usage |
| `wprocess` | Inspect running processes |

### Network

| Command | Description |
|---|---|
| `wnetwork` | Display network information |
| `wscan` | Scan or inspect local network devices |
| `wports` | Inspect listening ports |
| `wdns` | Perform DNS lookups |

### Security

| Command | Description |
|---|---|
| `waudit` | Perform basic security checks |
| `wssh` | Inspect SSH configuration |
| `wfirewall` | Inspect and manage firewall settings |

### Administration

| Command | Description |
|---|---|
| `wservices` | Manage system services |
| `wusers` | Inspect user accounts |
| `wupdates` | Check system updates |
| `wlogs` | View system logs |

### Storage

| Command | Description |
|---|---|
| `wbackup` | Create and manage backups |
| `wstorage` | Analyze storage usage |
| `wlarge` | Find large files |

> **Note:** Commands are available only when their corresponding scripts are installed and registered by the installer.

---

## 🛠️ Configuration

W-Tech Server Tools uses configuration files to customize the terminal environment.

| File | Purpose |
|---|---|
| `colors.sh` | Defines terminal colors |
| `aliases.sh` | Defines command shortcuts |
| `prompt.sh` | Customizes the Bash prompt |

These files are loaded through the user's `.bashrc` configuration.

---

## 🗑️ Uninstallation

To remove W-Tech Server Tools, execute:

```bash
./uninstall.sh
```

Restart your terminal or reload Bash:

```bash
source ~/.bashrc
```

The uninstaller should remove the W-Tech configuration and installed tool files while preserving unrelated user configurations.

---

## 🔒 Security & Responsible Usage

W-Tech Server Tools is intended for legitimate system administration, learning and authorized network analysis.

Some operations may require administrator privileges.

- Review commands before executing them with `sudo`.
- Confirm sensitive operations before modifying system settings.
- Use network scanning tools only on networks you own or are authorized to inspect.
- Verify backup destinations before deleting or replacing files.
- Avoid modifying firewall or SSH settings remotely without a recovery plan.

---

## 🗺️ Roadmap

The project will evolve progressively.

- [x] Initial project structure
- [x] Installation and uninstallation scripts
- [x] Terminal configuration
- [x] System monitoring tools
- [x] Network utilities
- [x] Administration utilities
- [ ] Interactive system dashboard
- [ ] Improved error handling
- [ ] Configuration management
- [ ] Additional monitoring features
- [ ] More detailed documentation

*Roadmap items will be updated according to actual development progress.*

---

## 👨‍💻 Author

<div align="center">

### Warren LELACK

**W-Tech**

<br>

[![GitHub](https://img.shields.io/badge/GitHub-lelackwarren--ui-181717?style=for-the-badge&logo=github)](https://github.com/lelackwarren-ui)

</div>

---

<div align="center">

**W-TECH — Learn. Build. Improve.**

Made with ❤️ and Bash on Ubuntu.

</div>