
# Jenkins Installation Automation

## Overview

A modular DevOps automation project designed to provision
an isolated Ubuntu environment, install Jenkins, validate
its availability, and automate environment cleanup using
Docker and Bash.

## Business Problem

Manual software installation can introduce configuration
inconsistencies, human errors, and operational delays.

This project aims to provide a repeatable, reusable, and
version-controlled automation solution for installing
Jenkins on Ubuntu environments.

## Project Objectives

- Automate Ubuntu container provisioning.
- Automate Java and Jenkins installation.
- Automate Jenkins startup.
- Implement automated installation validation.
- Automate test environment cleanup.
- Implement CI/CD for automation scripts.
- Support future cloud infrastructure integration.

## Technologies

- Ubuntu Linux
- Docker
- Bash Scripting
- Jenkins
- Git and GitHub
- GitHub Actions
- ShellCheck (planned)
- Terraform (planned)
- Ansible (planned)

## Project Structure

- scripts/ - Individual automation scripts
- docs/ - Technical documentation
- .github/workflows/ - CI/CD workflows
- run-lab.sh - Master orchestration script

## Engineering Principles

- Automation
- Modularity
- Reusability
- Idempotency
- Reproducibility
- Separation of concerns
- Version control
- Automated testing

## Project Status

Under active development.

## Author

Suwaibou Jaiteh
