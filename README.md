# MemQuarry

**MemQuarry** is a Linux volatile memory acquisition and analysis toolkit. It provides a kernel module for capturing physical memory (RAM) and a Python-based analysis interface that integrates with Volatility 3 for forensic analysis.

## Features

- **Memory Acquisition**: Kernel module (LKM) to dump physical memory in LiME, padded, or raw formats
- **Multiple Output Methods**: Write to disk or stream over TCP
- **Integrity Verification**: Optional cryptographic digest (MD5, SHA1, SHA256, etc.)
- **Compression**: Optional zlib compression during acquisition
- **Analysis Integration**: Built-in Volatility 3 plugin runner for Linux memory analysis
- **Symbol Generation**: Automatic Linux ISF symbol file generation via dwarf2json
- **Cross-Kernel Support**: Compatible with Linux kernels 2.6.11+

## Installation

### Prerequisites

- Linux kernel headers matching your running kernel
- `make` and GCC
- Root/sudo access (required for kernel module operations)
- Python 3.8+
- Volatility 3 (for analysis features)

### Building the Kernel Module

```bash
cd src
make
```

This will produce `memquarry-<kernel-version>.ko` in the `src/` directory.

### Installing Volatility 3

```bash
# Using pip
pip3 install volatility3

# Or set custom path
export MEMQUARRY_VOLATILITY=/path/to/vol
```

## Usage

Run the main interface (requires root):

```bash
sudo python3 memquarry.py
```

### Main Menu Options

1. **Build kernel module** - Compile the LKM for your current kernel
2. **Acquire volatile memory** - Capture RAM to a file
3. **Module / analysis status** - Check build status, Volatility, symbols
4. **Analyze memory image** - Run Volatility plugins on captured memory

### Memory Acquisition

During acquisition, you'll be prompted for:
- Output file path (default: `reports/memory/memquarry_<timestamp>.lime`)
- Format: `lime` (recommended), `padded`, or `raw`
- Digest algorithm (optional): md5, sha1, sha256, etc.
- Compression: enable zlib compression (y/N)

### Memory Analysis

Select a captured memory image, then choose from:
- Quick triage (banners, pslist, pstree, lsmod, sockstat)
- Individual plugins: process list, bash history, kernel modules, network sockets, malfind, etc.

## Configuration

Environment variables:
- `MEMQUARRY_VOLATILITY` - Path to Volatility 3 `vol` executable
- `MEMQUARRY_DWARF2JSON` - Path to dwarf2json binary
- `VOLATILITY3_BIN` - Alternative Volatility 3 path

## Output Formats

| Format | Description |
|--------|-------------|
| `lime` | LiME format with range headers (recommended for Volatility) |
| `padded` | Raw memory with zero-padding for non-RAM regions |
| `raw` | Raw memory dump without headers or padding |

## Directory Structure

```
MemQuarry/
├── memquarry.py          # Main Python interface
├── src/                  # Kernel module source
│   ├── main.c           # Core acquisition logic
│   ├── disk.c           # Disk output backend
│   ├── tcp.c            # TCP output backend
│   ├── hash.c           # Cryptographic digest
│   ├── deflate.c        # zlib compression
│   ├── memquarry.h      # Header definitions
│   └── Makefile         # Kernel module build
├── reports/
│   ├── memory/          # Captured memory images
│   └── memory-analysis/ # Volatility plugin outputs
└── symbols/
    └── linux/           # Generated ISF symbol files
```

## Kernel Module Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `path` | string | Output file path or `tcp:<port>` |
| `format` | string | `lime`, `padded`, or `raw` |
| `dio` | int | Enable direct I/O (0/1) |
| `digest` | string | Hash algorithm (md5, sha1, sha256, etc.) |
| `compress` | int | Enable zlib compression (0/1) |
| `port` | int | TCP port (when path=tcp:<port>) |
| `localhostonly` | int | Bind to loopback only (0/1) |
| `timeout` | long | Read timeout in ms (timing builds) |

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

The kernel module component is derived from LiME (Linux Memory Extractor) and is licensed under GPL-2.0-only.

## Author

**Arush Shakya**
- GitHub: [@agiprogrammerch](https://github.com/agiprogrammerch)
- Instagram: [@agi_programmer](https://instagram.com/agi_programmer)

## Acknowledgments

- Based on [LiME](https://github.com/504ensics/LiME) by Joe Sylve
- Uses [Volatility 3](https://github.com/volatilityfoundation/volatility3) for analysis
- Uses [dwarf2json](https://github.com/volatilityfoundation/dwarf2json) for symbol generation