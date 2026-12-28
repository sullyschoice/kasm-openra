# Kasm OpenRA
OpenRA (https://www.openra.net) is an open-source engine that recreates the classic Command & Conquer real-time strategy games. This image includes Red Alert, Tiberian Dawn and Dune 2000, packaged for Kasm Workspaces (https://kasmweb.com)

The original game files are not in the image. OpenRA offers to download them the first time you start each game. Use a persistent profile to keep them and your saved games.

A menu asks which game to play. Set the `OPENRA_MOD` environment variable to `ra`, `cnc` or `d2k` to skip it. A GPU is optional.

Load this image into Kasm Workspaces by adding the Sully's Choice Kasm Workspace Registry: https://sullyschoice.github.io/kasm-registry/

## Tags
- `latest`, `1.19.0-rolling` - Kasm Workspaces 1.19 and older
- `1.20.0-rolling` - Kasm Workspaces 1.20 and newer

## Manual Run

```bash
sudo docker run --rm -it --shm-size=512m -p 6901:6901 -e VNC_PW=password sccr.sullyschoice.net/sullyschoice/kasm-openra:latest
```

Access via your browser: `https://<your ip>:6901` username: `kasm` , password: `password`

## Build
```bash
sudo docker build -t openra:latest -f Dockerfile .
# Kasm 1.20 variant
sudo docker build --build-arg BASE_TAG=develop -t openra:1.20.0-rolling -f Dockerfile .
# Pin an OpenRA release instead of the latest
sudo docker build --build-arg OPENRA_VERSION=release-20250330 -t openra:latest -f Dockerfile .
```
