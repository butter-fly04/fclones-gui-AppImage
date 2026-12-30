# fclones-gui AppImage

Unofficial AppImage of [fclones-gui](https://github.com/pkolaczk/fclones-gui), a duplicate file finder and remover, built with [Anylinux-AppImages](https://github.com/pkgforge-dev/Anylinux-AppImages).

**[Download the latest release](../../releases/latest)** (x86_64 and aarch64)

```sh
chmod +x ./*.AppImage
./*.AppImage
```

## Updating to a new upstream version

Edit `TAG` and `COMMIT` in `get-dependencies.sh`, push, and run the workflow.

Packaging scripts are based on [TEMPLATE-AppImage](https://github.com/pkgforge-dev/TEMPLATE-AppImage) (MIT).
