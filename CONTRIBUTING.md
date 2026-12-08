# Contributing to MemQuarry

Thank you for your interest in contributing to MemQuarry! This document provides guidelines for contributing to the project.

## Code of Conduct

By participating in this project, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## How to Contribute

### Reporting Bugs

1. Check existing issues first to avoid duplicates
2. Open a new issue with:
   - Clear, descriptive title
   - Steps to reproduce
   - Expected vs actual behavior
   - Kernel version (`uname -r`)
   - Distribution and version
   - Relevant logs (`dmesg`, Python traceback)

### Suggesting Features

1. Open an issue with the "enhancement" label
2. Describe the feature and use case
3. Explain why it would benefit users

### Pull Requests

1. **Fork** the repository
2. **Create a branch** from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes** following the style guides below
4. **Test thoroughly** - build the module, test acquisition and analysis
5. **Commit** with clear messages:
   ```
   type(scope): brief description

   Longer explanation if needed
   ```
6. **Push** and open a Pull Request

## Development Setup

### Kernel Module Development

```bash
cd src
make clean
make              # Build for current kernel
make debug        # Build with debug logging (LIME_DEBUG)
```

### Python Development

```bash
# Run directly (requires sudo for module operations)
sudo python3 memquarry.py

# Or run specific functions for testing
python3 -c "from memquarry import find_volatility; print(find_volatility())"
```

### Testing Checklist

Before submitting a PR, verify:

- [ ] Module builds without warnings (`make`)
- [ ] Module loads/unloads cleanly (`insmod`/`rmmod`)
- [ ] Memory acquisition works (lime, padded, raw formats)
- [ ] Digest generation works (md5, sha1, sha256)
- [ ] Compression works (if CONFIG_ZLIB_DEFLATE enabled)
- [ ] TCP mode works (if testing network output)
- [ ] Python interface runs without errors
- [ ] Volatility integration works (if symbols available)
- [ ] No hardcoded paths or usernames

## Code Style

### C (Kernel Module)

- Follow Linux kernel coding style (see `Documentation/process/coding-style.rst` in kernel source)
- Use tabs for indentation (8 columns)
- Braces on same line for functions, new line for control structures
- Maximum line length: 100 columns
- Use `DBG()` macro for debug output (only compiled with `LIME_DEBUG`)

### Python

- Follow PEP 8 (use `black` or `ruff` for formatting)
- Type hints for all function signatures
- Docstrings for public functions (Google or NumPy style)
- Maximum line length: 100 columns
- Use `pathlib.Path` for filesystem operations

### Commit Message Format

```
type(scope): subject

body (optional)

footer (optional)
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation only
- `style`: Formatting, no code change
- `refactor`: Code restructuring
- `test`: Adding tests
- `chore`: Maintenance

Examples:
```
feat(acquisition): add support for sha512 digest
fix(module): handle invalid PFN on SPARSEMEM systems
docs(readme): update installation instructions
```

## Kernel Compatibility

MemQuarry supports Linux kernels 2.6.11+. When adding features:

1. Use version checks: `#if LINUX_VERSION_CODE >= KERNEL_VERSION(x,y,z)`
2. Test on multiple kernel versions if possible
3. Provide fallbacks for older kernels
4. Document minimum kernel version for new features

## Adding Volatility Plugins

To add a new analysis plugin:

1. Add entry to `PLUGINS` dict in `memquarry.py`
2. Specify `(display_name, plugin_name, requires_symbols)`
3. Test with actual memory dump
4. Update README with plugin description

## Architecture Notes

### Kernel Module (`src/`)

- `main.c`: Core acquisition loop, resource walking, format handling
- `disk.c`: File output backend (direct I/O support)
- `tcp.c`: TCP socket output backend
- `hash.c`: Cryptographic digest (crypto API)
- `deflate.c`: zlib compression (CONFIG_ZLIB_DEFLATE)
- `memquarry.h`: Shared definitions and macros

### Python Interface (`memquarry.py`)

- Menu-driven CLI for acquisition and analysis
- Volatility 3 subprocess management
- Symbol file generation via dwarf2json
- Cross-platform path handling (no hardcoded usernames)

## License

By contributing, you agree that your contributions will be licensed under:
- **MIT License** for Python code and documentation
- **GPL-2.0-only** for kernel module code (derived from LiME)

## Questions?

Open a GitHub Discussion or contact the maintainer:
- **Arush Shakya** - [@agiprogrammerch](https://github.com/agiprogrammerch)