#!/usr/bin/env bash
# One-time toolchain setup for WSL2 Ubuntu.
# Installs: OSS CAD Suite (Yosys, SymbiYosys, Verilator, Icarus, solvers),
#           a Python venv with cocotb, pyuvm, cocotb-coverage, pytest.
# Usage:  bash setup_wsl.sh
set -euo pipefail

TOOLS_DIR="$HOME/tools"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Moving Makefiles and CI into place"
cd "$REPO_DIR"
[ -f Makefile ] || mv scaffold/Makefile.root Makefile
[ -f tb/Makefile ] || mv scaffold/Makefile.tb tb/Makefile
[ -f toolcheck/Makefile ] || mv scaffold/Makefile.toolcheck toolcheck/Makefile
mkdir -p .github/workflows
[ -f .github/workflows/ci.yml ] || mv scaffold/ci.yml.txt .github/workflows/ci.yml
rmdir scaffold 2>/dev/null || true

echo "==> apt packages"
sudo apt-get update -q
sudo apt-get install -y -q make python3-venv python3-pip curl git gtkwave iverilog build-essential

echo "==> OSS CAD Suite (latest release)"
mkdir -p "$TOOLS_DIR"
if [ ! -d "$TOOLS_DIR/oss-cad-suite" ]; then
    URL=$(curl -s https://api.github.com/repos/YosysHQ/oss-cad-suite-build/releases/latest \
        | grep -o 'https://[^"]*oss-cad-suite-linux-x64-[0-9]*\.tgz' | head -1)
    echo "    downloading $URL"
    curl -L "$URL" -o /tmp/oss-cad-suite.tgz
    tar -xzf /tmp/oss-cad-suite.tgz -C "$TOOLS_DIR"
    rm /tmp/oss-cad-suite.tgz
else
    echo "    already installed in $TOOLS_DIR/oss-cad-suite"
fi

if ! grep -q "oss-cad-suite/bin" "$HOME/.bashrc"; then
    echo "export PATH=\"$TOOLS_DIR/oss-cad-suite/bin:\$PATH\"" >> "$HOME/.bashrc"
fi
export PATH="$TOOLS_DIR/oss-cad-suite/bin:$PATH"

echo "==> Python venv in $REPO_DIR/.venv"
python3 -m venv "$REPO_DIR/.venv"
"$REPO_DIR/.venv/bin/pip" install -q --upgrade pip
"$REPO_DIR/.venv/bin/pip" install -q -r "$REPO_DIR/requirements.txt"

echo
echo "==> Versions"
yosys -V
verilator --version
iverilog -V 2>&1 | head -1
command -v sby >/dev/null && echo "sby OK" || echo "WARNING: sby not found"
"$REPO_DIR/.venv/bin/python" -c "import cocotb, pyuvm; print('cocotb', cocotb.__version__)"

echo
echo "Done. Open a new terminal (or run: source ~/.bashrc), then:"
echo "  cd $REPO_DIR && source .venv/bin/activate && make toolcheck"
