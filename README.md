# Lustre Development & Simulation Environment

A containerized environment to develop, compile, and simulate Lustre V6 dataflow programs using `lv6` on Apple Silicon Macs, Windows, and Linux.

---

## 🛠️ System Setup

Before starting, ensure that **Docker** is installed and running on your system.

### 🍏 macOS Setup
1. Download and install [Docker Desktop for Mac](https://www.docker.com/products/docker-desktop/) (Choose Apple Silicon or Intel based on your processor).
2. Open Docker Desktop and ensure the daemon is running.
3. Open your terminal in this directory.

### 🪟 Windows Setup
*Recommendation: Use WSL2 (Windows Subsystem for Linux).*
1. Install [Docker Desktop for Windows](https://www.docker.com/products/docker-desktop/) and enable WSL2 integration.
2. Open **PowerShell** or your **WSL2 Linux Terminal** in this directory.

### 🐧 Linux Setup
1. Install Docker Engine and Docker Compose:
   ```bash
   sudo apt-get install docker-ce docker-buildx-plugin docker-compose-plugin
   ```
2. Make sure your user is in the `docker` group to avoid running with `sudo`:
   ```bash
   sudo usermod -aG docker $USER
   ```

---

## 🚀 Running Lustre Programs (Single-Command Execution)

You can compile, build, and run Lustre nodes inside the container in a **single command** from your host terminal.

### From macOS & Linux Terminal
```bash
docker compose run --rm lustre-env ./run_lustre.sh tutorial/q2.lus
```

### From Windows PowerShell
```powershell
docker-compose run --rm lustre-env ./run_lustre.sh tutorial/q2.lus
```

*This command automatically pulls the pre-built image from your Docker Hub (`salmanghori/lustre-env:latest`), spins up the container, parses the main node from your `.lus` file, compiles it using `lv6`, starts the interactive simulation, and cleans up temporary generated files when you exit.*

---

## 💻 Interactive Development Mode

If you prefer to write and test code interactively inside the container shell:

1. **Enter the container**:
   ```bash
   ./run.sh
   ```
   *(On Windows PowerShell, use `docker-compose run --entrypoint bash lustre-env` or run `./run.sh` inside WSL).*

2. **Execute the helper script inside the container**:
   ```bash
   ./run_lustre.sh tutorial/q2.lus
   ```

3. **Or run manually using `lv6` directly**:
   ```bash
   # Compile and build using lv6 (generates main.exec)
   lv6 tutorial/q2.lus -node Test2 -2c -cc
   
   # Run the simulator
   ./Test2.exec
   ```

4. **Exit the container**:
   Type `exit` and hit Enter.

---

## 🐳 Docker Hub Registry Details

This project is published on Docker Hub. You can pull or push the images with the following tags:

### Pulling the Image:
```bash
# Pull the latest image:
docker pull salmanghori/lustre-env:latest

# Pull the specific tag version:
docker pull salmanghori/lustre-env:tagname
```

### Pushing the Image:
```bash
# Tag and push the latest image:
docker tag lustre-dev-env:latest salmanghori/lustre-env:latest
docker push salmanghori/lustre-env:latest

# Tag and push the tagname image:
docker tag lustre-dev-env:latest salmanghori/lustre-env:tagname
docker push salmanghori/lustre-env:tagname
```

