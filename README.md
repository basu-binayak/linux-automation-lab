# Linux Automation Lab

**A practical Linux systems engineering, Bash scripting, and automation repository.**

This repository is a structured, hands-on journey into Linux, shell scripting, system administration, and automation engineering.

It combines foundational Linux concepts with practical scripts, system utilities, and integrated projects designed to solve real-world problems.

The objective is not simply to learn Linux commands, but to understand how Linux systems work and how repetitive operational tasks can be automated reliably.

---

## Objectives

- Develop strong Linux command-line proficiency.
- Learn Bash scripting from fundamentals to advanced automation.
- Automate filesystem and directory operations.
- Process structured and unstructured text data.
- Monitor Linux system resources and processes.
- Understand users, groups, permissions, and ownership.
- Automate networking and connectivity checks.
- Manage background processes and scheduled jobs.
- Implement logging, error handling, and reliable scripts.
- Integrate Linux automation with Python and Git.
- Build reusable tools for research and data engineering workflows.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Ubuntu Linux / WSL2 | Primary environment |
| Bash | Shell scripting and automation |
| GNU Coreutils | Filesystem and system utilities |
| grep, sed, awk | Text processing |
| find, xargs | Filesystem automation |
| cron | Task scheduling |
| curl | Networking and HTTP requests |
| tar, gzip | Compression and backups |
| Git | Version control |
| Python | Extended automation and data processing |
| ShellCheck | Bash static analysis |

---

## Learning Modules

The repository is divided into 12 structured modules.

| Module | Topic | Coverage |
|---|---|---|
| 01 | Bash Fundamentals | Variables, input, arithmetic, conditions, loops, functions, arrays |
| 02 | File and Directory Automation | File operations, searching, renaming, organising, backups |
| 03 | Text Processing | grep, sed, awk, sorting, CSV processing |
| 04 | System Monitoring | CPU, memory, disk, processes, system reports |
| 05 | Users and Permissions | Users, groups, chmod, ownership, permissions |
| 06 | Networking | Ping, DNS, curl, HTTP, port checks |
| 07 | Process Automation | Background jobs, parallel execution, cron, locking |
| 08 | Logging and Error Handling | Exit codes, logging, traps, strict mode |
| 09 | CLI Arguments | Positional arguments, getopts, menus |
| 10 | Compression and Storage | tar, gzip, archives, disk analysis |
| 11 | Git and Development Workflow | Git automation, backups, Python environments |
| 12 | Integrated Projects | Combining Linux concepts into practical systems |

Each module contains practical scripts, exercises, and demonstrations.

---

## Practical Projects

The following projects combine multiple concepts from the learning modules.

### 1. Automated File Organizer

A utility that automatically organises files according to their extensions.

**Concepts:** Bash, loops, conditions, filesystem operations, find.

### 2. CSV Analytics Report Generator

A lightweight command-line analytics utility that processes CSV datasets and generates descriptive statistics.

**Concepts:** AWK, text processing, arithmetic, file handling.

### 3. Linux System Monitor

A script that periodically monitors CPU, memory, disk usage, and system load.

**Concepts:** Linux utilities, process monitoring, logging, scheduling.

### 4. Website Availability Monitor

A utility that periodically checks website availability and records the results.

**Concepts:** curl, networking, loops, error handling, logs.

### 5. ResearchOps Automation Toolkit

An integrated automation utility that creates project directories, generates system reports, manages logs, and creates backups.

**Concepts:** Bash, filesystem automation, system monitoring, logging, compression.

---

## Repository Structure

```text
linux-automation-lab/
│
├── docs/           # Documentation and references
├── modules/        # 12 structured learning modules
├── projects/       # Integrated practical projects
├── scripts/        # Reusable automation utilities
├── examples/       # Sample datasets and configurations
├── tests/          # Script validation and tests
├── reports/        # Generated reports
└── logs/           # Runtime logs
```

See the individual directories for module-specific documentation and implementations.

---

## Environment Setup

The primary development environment is Ubuntu Linux running through WSL2.

### 1. Update Ubuntu

```bash
sudo apt update
sudo apt upgrade -y
```

### 2. Install essential tools

```bash
sudo apt install -y \
    bash \
    coreutils \
    findutils \
    grep \
    sed \
    gawk \
    curl \
    wget \
    git \
    tar \
    gzip \
    zip \
    unzip \
    shellcheck \
    cron
```

### 3. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/linux-automation-lab.git

cd linux-automation-lab
```

### 4. Run a script

```bash
chmod +x path/to/script.sh

./path/to/script.sh
```

Alternatively:

```bash
bash path/to/script.sh
```

---

## Script Validation

Shell scripts should be checked before being used in real environments.

Run ShellCheck:

```bash
shellcheck path/to/script.sh
```

Check Bash syntax:

```bash
bash -n path/to/script.sh
```

Execute scripts against test data before using them on important files or system directories.

---

## Development Principles

This repository follows a practical engineering approach:

1. **Modularity:** Each script should solve a specific problem.
2. **Reusability:** Common operations should be implemented as reusable functions or utilities.
3. **Reliability:** Scripts should validate inputs and handle errors.
4. **Safety:** Destructive operations should require deliberate user action.
5. **Documentation:** Each module and project should explain its purpose and usage.
6. **Reproducibility:** Scripts should work consistently in a documented environment.
7. **Testing:** Important scripts should be validated using sample inputs.

---

## Future Scope

The repository can gradually expand into:

- Advanced Bash scripting and shell utilities.
- Linux process and resource management.
- Networking and service administration.
- Systemd services and timers.
- SSH and remote automation.
- Docker and container management.
- CI/CD automation.
- Python-based Linux automation.
- Database administration and backup automation.
- Research and data engineering pipelines.
- Monitoring, logging, and infrastructure automation.

---

## Learning Philosophy

The goal is to move from executing individual Linux commands to designing complete automation workflows.

Every module should result in working scripts, and every integrated project should demonstrate how multiple Linux concepts can solve a practical problem.

**Learn the command. Understand the system. Automate the workflow.**

---
