---
title: Installation
description: Install Privateer on Windows, Linux, or macOS, and verify the install.
weight: 1
aliases: [/getting-started/installation/]
---

Choose the option that matches your platform:

* **macOS, Linux, or WSL:** use [Option 1, the install script](#option-1-install-via-script-macos--linux--wsl). On macOS you can use [Option 4, Homebrew](#option-4-homebrew-macos) instead.
* **Windows:** use [Option 2, the release ZIP](#option-2-download-from-github-releases) or [Option 3, build from source](#option-3-build-from-source). The install script does not run in PowerShell.
* **Contributors, or anyone who wants unreleased code:** use [Option 3, build from source](#option-3-build-from-source) on any platform.

## Option 1: Install via script (macOS / Linux / WSL)

```bash
/bin/bash -c "$(curl -sSL https://raw.githubusercontent.com/privateerproj/pvtr/main/install.sh)"
```

The script detects your OS and architecture, downloads the latest release binary, verifies the checksum, and installs `pvtr` to `~/.privateer/bin`. It then asks whether to add that directory to your PATH for bash, zsh or fish. The default is no, so answer `y`. If you decline, run it without a terminal, or use another shell, it only prints the line to add yourself and changes nothing. Pass `-y` to add it without asking. Open a new terminal afterwards so the change applies. If `pvtr version` still says command not found, see [pvtr: command not found](/how-to/troubleshoot/#pvtr-command-not-found).

**Windows:** this script will not run in PowerShell, `/bin/bash` doesn't exist and `curl` is an alias for `Invoke-WebRequest`, which rejects the `-sSL` flags. Use Option 2 or Option 3 instead. (It does work inside WSL, since that's a Linux environment.)

Verify the installation completed successfully:

```bash
pvtr version
```

## Option 2: Download from GitHub Releases

Visit the [releases page](https://github.com/privateerproj/pvtr/releases) and download the archive for your platform.

**Linux and macOS:**

```bash
# Extract the archive
tar xzf pvtr_*.tar.gz

# Move the binary to a directory on your PATH
mv pvtr /usr/local/bin/pvtr

# Ensure it is executable
chmod +x /usr/local/bin/pvtr

# Create the default plugin directory
mkdir -p $HOME/.privateer/bin
```

**Windows (PowerShell):**

1. Download `pvtr_Windows_x86_64.zip` from the [releases page](https://github.com/privateerproj/pvtr/releases). These steps assume your browser saved it to your `Downloads` folder. If it went somewhere else, change the path in the first command.
2. Extract the ZIP. `pvtr.exe` sits at the top level of the archive, next to `LICENSE` and `README.md`, so after this command it is at `$HOME\Downloads\pvtr\pvtr.exe`:

```powershell
Expand-Archive "$HOME\Downloads\pvtr_Windows_x86_64.zip" -DestinationPath "$HOME\Downloads\pvtr" -Force
```

If you used File Explorer's **Extract All** instead, `pvtr.exe` is in the folder Explorer created (by default `$HOME\Downloads\pvtr_Windows_x86_64\`). Use that path in the `Move-Item` command below.

3. Create a `bin` directory, move `pvtr.exe` into it, and add it to your PATH:

```powershell
mkdir $HOME\bin -Force
Move-Item "$HOME\Downloads\pvtr\pvtr.exe" $HOME\bin\
[Environment]::SetEnvironmentVariable(
    "Path",
    [Environment]::GetEnvironmentVariable("Path", "User") + ";$HOME\bin",
    "User")
```

4. Create the default plugin directory:

```powershell
mkdir $HOME\.privateer\bin -Force
```

5. **Close and reopen PowerShell** (so the new PATH takes effect), then verify:

```powershell
pvtr version
```

## Option 3: Build from source

Use this option if you want to run the latest unreleased code or contribute to Privateer development.

**Prerequisites:** Go 1.27 or later (`go.mod` requires Go 1.27.4). Make is optional (used by the build scripts on macOS/Linux).

**macOS / Linux:**

```bash
# Clone the repository
git clone https://github.com/privateerproj/pvtr.git
cd pvtr

# Download dependencies
go mod tidy

# Build and run tests
make build

# Move the binary to your PATH
cp pvtr /usr/local/bin/pvtr
```

**Windows (PowerShell):** `make` and `bash` aren't available by default, so build directly with Go:

```powershell
git clone https://github.com/privateerproj/pvtr.git
cd pvtr
go mod tidy
go build -o pvtr.exe .
.\pvtr.exe version
```

Verify:

```bash
pvtr version
```

**Note:** A build from source reports `edge` (or `edge-dev` if you have uncommitted changes) as the version string rather than a release number. This is expected. If you need a stable, versioned build, use Option 1 or Option 2 instead.

## Option 4: Homebrew (macOS)

```bash
brew install privateerproj/tap/pvtr
```

Homebrew manages updates automatically. To upgrade later:

```bash
brew upgrade privateerproj/tap/pvtr
```

Verify:

```bash
pvtr version
```

## Verify installation

```bash
pvtr version
```

**Expected output** depends on how you installed:

* A **released binary** (install script, GitHub release, or Homebrew) prints its release version, e.g. `0.24.3`.
* A **source build** prints `edge` (or `edge-dev` if you have uncommitted local changes). This is expected as source builds aren't stamped with a release number.

For a full view of your installation, use `pvtr env`:

```bash
pvtr env
```

Example output:

```text
Binary:      C:\Users\Lucy\bin\pvtr.exe
Config:      none
Plugins Dir: C:\Users\Lucy\.privateer\bin
Plugins:     openssf/github-repo@0.34.0
Version:     edge-dev
Commit:      3c8d139a413ce0ba2a1721036dbb6aba66a15d48
Build Time:  2026-05-23T20:54:22Z
Go Version:  go1.27.4
OS/Arch:     windows/amd64
```
