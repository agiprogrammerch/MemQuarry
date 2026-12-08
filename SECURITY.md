# Security Policy

## Supported Versions

| Version | Supported          |
| ------- | ------------------ |
| v1.0.x  | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability in MemQuarry, please report it responsibly:

1. **Do not** open a public issue for security vulnerabilities
2. Email the details to: **security@agiprogrammerch.com** (or create a private GitHub security advisory)
3. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

We will acknowledge receipt within 48 hours and provide a timeline for assessment and remediation.

## Security Considerations

### Kernel Module (LKM)

- **Requires root privileges**: The kernel module must be loaded with `insmod` as root
- **Direct memory access**: The module reads physical RAM directly - ensure only trusted users have sudo access
- **Output file permissions**: Memory dumps may contain sensitive data (passwords, keys, PII) - protect output files accordingly
- **TCP mode**: When using TCP output, ensure network is trusted; consider using `localhostonly=1` for local analysis

### Python Interface

- **Runs with sudo**: The main menu requires root for module operations
- **Subprocess execution**: Uses `subprocess.run` for `insmod`, `rmmod`, `make`, and Volatility - ensure PATH is secure
- **File operations**: Creates files in `reports/` and `symbols/` - verify directory permissions

### Memory Dumps

Memory captures contain **all** system memory including:
- Process memory (credentials, encryption keys, tokens)
- Kernel structures
- Network buffers
- File system caches

**Handle with extreme care:**
- Encrypt dumps at rest
- Limit access to authorized forensic analysts
- Securely delete when no longer needed (`shred` or `wipe`)

### Volatility Analysis

- Volatility plugins run in user space but parse untrusted memory data
- Keep Volatility updated to latest version
- Run analysis in isolated environments when possible

## Best Practices

1. **Minimize attack surface**: Only build/load the module when actively acquiring memory
2. **Use digest verification**: Always specify a digest algorithm (e.g., `sha256`) to verify dump integrity
3. **Secure the output**: Write to encrypted storage or tmpfs with restricted permissions
4. **Audit access**: Log all `insmod`/`rmmod` operations via auditd
5. **Clean up**: Unload the module immediately after acquisition (`rmmod memquarry`)

## Threat Model

| Threat | Mitigation |
|--------|------------|
| Unauthorized memory access | Require root; restrict sudo access |
| Memory dump theft | Encrypt output; secure deletion |
| Malicious kernel module | Verify module signature; build from source |
| Volatility plugin exploits | Update regularly; sandbox analysis |
| TCP interception | Use `localhostonly=1` or TLS tunnel |

## Contact

For security questions or concerns:
- **Arush Shakya** - [@agiprogrammerch](https://github.com/agiprogrammerch)
- GitHub Security Advisories: https://github.com/agiprogrammerch/MemQuarry/security/advisories