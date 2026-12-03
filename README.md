
# NodeHealth - Automated Linux Server Monitoring

![AWS](https://img.shields.io/badge/AWS-EC2-orange)
![Linux](https://img.shields.io/badge/OS-Ubuntu-E95420)
![Shell](https://img.shields.io/badge/Script-Bash-green)
![Storage](https://img.shields.io/badge/Storage-Amazon%20S3-blue)

## Overview

NodeHealth is an automated Linux server health monitoring
solution built using Bash scripting and AWS services.

The project collects important system health metrics from
an Ubuntu EC2 instance, generates a health report, and
automatically uploads the report to Amazon S3.

Linux Cron is used to schedule the monitoring script.

## Architecture

```text
       AWS EC2 (Ubuntu)
              |
       IAM Instance Role
              |
       AWS CLI (v2)
              |
       Linux Cron Job
              |
       nodehealth.sh
              |
       System Health Report
              |
       Local Reports Directory
              |
       Amazon S3 Bucket
              |
       daily-reports/
```

## Technologies Used

- AWS EC2
- AWS IAM
- Amazon S3
- AWS CLI Version 2
- Ubuntu Linux
- Bash Shell Scripting
- Linux Cron
- Git and GitHub

## Features

The monitoring script collects:

- Server uptime and load average
- CPU load information
- Memory utilization
- Disk utilization
- Top running processes
- Filesystem inode utilization
- Failed systemd services

Additional functionality:

- Generates timestamped server health reports
- Stores reports locally
- Uploads reports to Amazon S3
- Uses an EC2 IAM instance role for AWS authentication
- Runs automatically through Linux Cron

## AWS Configuration

### 1. S3 Bucket

Created an S3 bucket named `nodehealth`.

Reports are stored under:

`daily-reports/`

### 2. IAM Role

Created an IAM role named `s3role` and attached it
to the EC2 instance.

The role provides the required S3 permissions
for bucket listing and report uploads.

### 3. AWS CLI

Installed AWS CLI Version 2 on the Ubuntu EC2 instance.

Verified bucket access using:

```bash
aws s3 ls s3://nodehealth/
```

### 4. Cron Automation

Configured a root cron job to execute the monitoring
script daily.

```bash
3 14 * * * /opt/nodehealth/nodehealth.sh >> /var/log/nodehealth-cron.log 2>&1
```

The EC2 instance uses UTC as its system timezone.

## Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/nodehealth-monitoring.git
```

Copy the script to the deployment directory:

```bash
sudo mkdir -p /opt/nodehealth
sudo cp nodehealth.sh /opt/nodehealth/
sudo chmod +x /opt/nodehealth/nodehealth.sh
```

Configure the EC2 instance with an IAM role that
has the required S3 permissions.

Ensure AWS CLI is installed and configured to use
the EC2 instance role.

Run the monitoring script:

```bash
sudo /opt/nodehealth/nodehealth.sh
```

## Verification

Check generated reports:

```bash
ls /opt/nodehealth/reports/
```

Check S3:

```bash
aws s3 ls s3://nodehealth/daily-reports/ --recursive
```

Check cron configuration:

```bash
sudo crontab -l
```

Check cron logs:

```bash
sudo cat /var/log/nodehealth-cron.log
```

## Future Improvements

- CloudWatch integration
- Email or SNS alerts for critical server metrics
- CPU and memory threshold-based alerts
- Multi-server monitoring
- Docker deployment
- Infrastructure provisioning using Terraform

## Author

Your Name

GitHub: https://github.com/pujaw24

