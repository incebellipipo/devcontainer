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

Replace `noble` with another tag, for example `rust`.

See [all tags on Docker Hub](https://hub.docker.com/r/incebellipipo/devcontainer/tags).
