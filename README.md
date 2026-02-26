# Automated AES Boomerang Attack Optimizer

## 📌 Overview
This repository provides a MILP (Mixed-Integer Linear Programming) framework designed to automate the search for Related-Key Boomerang attacks on the AES block cipher.

Originally developed as part of research published at **ASIACRYPT 2022**, this version has been refactored for better usability, featuring cross-platform support (macOS/Linux), optimized build systems, and a modular directory structure.

## 🛠 Installation

### Prerequisites
To build and run this tool, you need:
* **C++ Compiler**: A compiler supporting **C++17** (e.g., `gcc` 7+ or `clang` 5+).
* **MILP Solver**: [Gurobi Optimizer](https://www.gurobi.com/) (Newest version is recommended).

### Building the Tool
The project uses a cross-platform Makefile that automatically detects your Operating System (Linux/macOS) and your Gurobi installation path.

1. **Clone the repository**:
   ```bash
   git clone https://github.com/HoaNP/aes-boomerang-tool.git
   cd aes-boomerang-tool
   ```
2. **Compile the source code**:

   ```bash
   # The Makefile will auto-detect Gurobi.
   # If Gurobi is in a custom path, use: make GRBPATH=/your/custom/path
   make
   ```
3. **Verify the build**:
   After a successful build, an executable named `aes_boomerang_tool` will be generated in the root directory.

## 🚀 Usage

### Basic Commands
The tool allows you to search for boomerang attacks by specifying the number of AES rounds and the key size via command-line arguments.

Command Syntax:

```bash
./aes_boomerang_tool --rounds <num_rounds> --key <key_size>
```

Parameters:

* `--rounds`: Number of AES rounds to analyze (e.g., 10, 12, 14).
* `--key`: Key size in bits. Supported values: 128, 192, 256.

**Example: Search for an 11-round attack on AES-128**
```bash
./aes_boomerang_tool --rounds 11 --key 128
```

### Cleanup
To remove compiled object files and the executable, run:

```bash
make clean
```

## 📂 Project Structure
* `src/`: Source code (.cpp)
* `include/`: Header files (.hpp)
* `ks_recovery/`: Key recovery procedures.


## 🎓 References
This implementation is based on the following academic works:

1. **Main Paper**: Derbez, P., Euler, M., Fouque, P.A., & **Nguyen, P. H.** (2022). *"Revisiting Related-Key Boomerang attacks on AES using computer-aided tool"*. ASIACRYPT2022. [Eprint](https://eprint.iacr.org/2022/725), [DOI](https://doi.org/10.1007/978-3-031-22969-5_3).
2. **Key Recovery Tool**: We utilize and integrate the attack search framework from [cbouilla/AES-attacks-finder](https://github.com/cbouilla/AES-attacks-finder), originally associated with the paper *"Automatic Search of Attacks on Round-Reduced AES and Applications"* (CRYPTO2011).
