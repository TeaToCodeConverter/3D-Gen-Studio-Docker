# 3d-gen-studio using comfyUI in Docker

This repository provides a Docker setup for running 3d-gen-studio using comfyUI. It allows you to easily deploy and manage the application in a containerized environment.

## Prerequisites

- Docker installed on your machine
- Basic knowledge of Docker and command-line interface
## Getting Started

1. Clone the repository:

```bash

git clone   

```

make sure the following folders are created in the same directory as the Dockerfile:

```bash
.
├── comfyui_data
│   ├── models
│   │   └── checkpoints
│   └── output
├── docker-compose.yml
├── Dockerfile
├── dockerfile.bk
├── Readme.md
├── scripts
│   ├── scripts
│   └── test_endpoints.sh
├── storage
└── test

```

2