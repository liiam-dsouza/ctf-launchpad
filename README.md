# Kali CTF Docker Environment

This repository provides a **portable, ready-to-use Kali Linux environment** for participating in CTFs. It uses Docker and Docker Compose to create a container with all the common CTF tools pre-installed, plus a shared folder for transferring files between your host and the container.

> Works on macOS, Linux, and Windows with Docker installed.

---

## 🧱 Features

- Fully preloaded Kali Linux container with common CTF tools:
  - Web/crypto/forensics tools: `nmap`, `gobuster`, `ffuf`, `sqlmap`, `dirsearch`, `john`, `hashcat`, `hydra`, `binwalk`, `exiftool`, `steghide`, etc.
  - Python libraries: `pwntools`, `requests`, `flask`
  - Binary exploitation tools: `gdb`, `pwndbg`
- Persistent workspace via Docker volumes (`/root`)
- Shared folder (`/shared`) for easy file transfer between host and container
- Simple scripts to:
  - `setup.sh` → build & start container (one-time)
  - `start.sh` → start container & attach shell
  - `stop.sh` → stop container
  - `reset.sh` → rebuild fresh container

---

## 📁 Folder Structure

```text
kali-ctf/
├── Dockerfile           # Container definition
├── docker-compose.yml   # Compose config
├── shared/              # Shared folder between host & container
├── setup.sh             # One-time setup script
├── start.sh             # Start container & attach shell
├── stop.sh              # Stop container
└── reset.sh             # Rebuild container from scratch
```

- /shared → Access this folder inside the container at /shared. Drop challenge files here to transfer easily between host and container.
- /root → Your workspace inside the container (persistent).

## 🚀 Quick Start

### 1. Clone the repo

```shell
git clone git@github.com:liiam-dsouza/ctf-launchpad.git
cd kali
```

### 2. Run one-time setup

```shell
./setup.sh
```

This will create the shared folder, build the Docker image, start the container and attach you to it.

### 3. Start the container later

```shell
./start.sh
```

Starts the container (if not running) and drops you into a shell.

### 4. Stop the container

```shell
./stop.sh
```

### 5. Rebuild from scratch

```shell
./reset.sh
```

Stops container, deletes volumes, rebuilds the image, and attaches to a fresh container.

## ⚡ Tips

Add a convenient alias on macOS/Linux:

```shell
echo "alias kc='./start.sh'" >> ~/.zshrc
source ~/.zshrc
```

Then just run `kc` to start & attach.
- Use /shared to transfer CTF files in/out of the container.
- Your work in /root persists across container restarts.

## 🧠 Notes

- Some tools may behave slightly differently on ARM Macs—most CTF challenges will work fine.
- This container is optimized for CLI-based CTFs (web, crypto, reversing, forensics, and basic binary exploitation).
- For GUI-heavy tools or advanced kernel exploits, consider a full VM setup.

## 💡 Contribution

Feel free to fork this repository and add:

- More preloaded CTF tools
- Wordlists and templates
- Custom Python scripts or challenge utilities

## 🌟 Show Your Support

If you find this useful, please consider:

- ⭐ Starring the repository
- 🐦 Sharing with others who might find it useful
- 🐛 Reporting bugs to help improve the tool
- 💡 Suggesting features for future versions
- 🤝 Contributing code or documentation

## Made with ❤️ by [Liam D'Souza](https://github.com/liiam-dsouza)
