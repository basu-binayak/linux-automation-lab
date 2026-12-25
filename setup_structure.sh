#!/usr/bin/env bash

set -Eeuo pipefail

# Existing GitHub repository directory
PROJECT_ROOT="/mnt/d/ISI_MTech/isi_placement/Linux/linux-automation-lab"

echo "Creating Linux Automation Lab structure..."

# Verify that the repository directory exists
if [[ ! -d "$PROJECT_ROOT" ]]; then
    echo "Error: Repository directory does not exist:"
    echo "$PROJECT_ROOT"
    exit 1
fi

cd "$PROJECT_ROOT"

# Documentation
mkdir -p docs/setup

# Module directories
modules=(
    "01-bash-fundamentals"
    "02-file-directory-automation"
    "03-text-processing"
    "04-system-monitoring"
    "05-users-permissions"
    "06-networking"
    "07-process-automation"
    "08-logging-error-handling"
    "09-cli-arguments"
    "10-compression-storage"
    "11-git-development-workflow"
    "12-integrated-projects"
)

for module in "${modules[@]}"; do
    mkdir -p "modules/$module/scripts"
    mkdir -p "modules/$module/exercises"

    # Each module gets a README
    touch "modules/$module/README.md"
done

# Special directories for text processing
mkdir -p modules/03-text-processing/{grep,sed,awk}

# Integrated projects
projects=(
    "01-file-organizer"
    "02-csv-analytics"
    "03-system-monitor"
    "04-website-monitor"
    "05-researchops-toolkit"
)

for project in "${projects[@]}"; do
    mkdir -p "projects/$project"/{scripts,tests,docs}
    touch "projects/$project/README.md"
done

# Reusable scripts
mkdir -p scripts/{system,filesystem,networking,backup,utilities}

# Examples and test data
mkdir -p examples/{sample-data,sample-logs,sample-configs}

# Tests
mkdir -p tests/{shellcheck,test-scripts}

# Generated output directories
mkdir -p reports logs

# Documentation files
touch docs/roadmap.md
touch docs/bash-reference.md
touch docs/linux-command-reference.md
touch docs/troubleshooting.md
touch docs/setup/ubuntu-wsl-setup.md
touch docs/setup/development-environment.md

# Root files (do not overwrite existing files)
touch README.md
touch .gitignore

# Keep empty directories visible to Git
touch reports/.gitkeep
touch logs/.gitkeep

echo
echo "========================================"
echo "Linux Automation Lab structure created!"
echo "========================================"
echo
echo "Repository location:"
pwd
echo
echo "Directory structure:"
find . -maxdepth 3 -type d | sort
