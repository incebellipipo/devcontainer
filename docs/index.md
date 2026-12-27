---
title: Use with VS Code
---

# Use with VS Code

## 1. Install

- [Docker](https://docs.docker.com/get-docker/)
- [VS Code](https://code.visualstudio.com/)
- The [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) extension

## 2. Add one file

In your project, create `.devcontainer/devcontainer.json`:

```json
{
  "name": "my-project",
  "image": "incebellipipo/devcontainer:noble",
  "remoteUser": "developer"
}
```

## 3. Open the container

1. Open your project in VS Code.
2. Press `F1`.
3. Run **Dev Containers: Reopen in Container**.

## Change the image

Replace `noble` with one of these tags:

| System | Tags |
|---|---|
| Ubuntu | `noble`, `jammy`, `focal`, `bionic`, `xenial` |
| Debian | `bookworm` |
| ROS 2 | `jazzy`, `humble`, `rolling` |
| ROS 1 | `noetic` |

All images work on `amd64` and `arm64`. The user `developer` can use `sudo` without a password.

VS Code may not connect to old systems, such as `xenial` and `bionic`.
