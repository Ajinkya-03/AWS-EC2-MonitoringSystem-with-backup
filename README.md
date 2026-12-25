# AWS-EC2-MonitoringSystem-with-backup
# EC2 Monitoring and Automated Backup on AWS

An Nginx server on EC2 with email alerts and nightly automated log backups to S3.

## Architecture
- EC2 (Nginx) -> CloudWatch alarms -> SNS -> Email
- EventBridge Scheduler -> Systems Manager Run Command -> backup.sh -> S3

## Tech stack
EC2, Amazon Linux 2023, Nginx, S3, CloudWatch, SNS, EventBridge Scheduler, Systems Manager, IAM, Bash

## Features
- Email alerts for high CPU and failed health checks
- Automated Log backup to S3 every night at 12:00 AM IST
- No SSH port and no access keys on the server

## Setup Guide

Use the same AWS region for everything (I used `MY REGION`).

1. **S3:** Create a private bucket.
2. **IAM:** Create an EC2 role with `AmazonSSMManagedInstanceCore` and `iam/ec2-s3-policy.json`.
3. **EC2:** Launch Amazon Linux 2023 with this role, allow HTTP and install Nginx.
4. **Script:** Save `backup.sh` to `/usr/local/bin/` and make it executable.
5. **SNS:** Create a topic and confirm your email.
6. **CloudWatch:** Add alarms for high CPU and failed status checks.
7. **EventBridge:** Create a scheduler role using the two scheduler files in `iam/`. Then schedule `scheduler-input.json` daily with Systems Manager `SendCommand`.

Replace `YOUR-BUCKET`, `ACCOUNT_ID` and `INSTANCE_ID` with your own values.
