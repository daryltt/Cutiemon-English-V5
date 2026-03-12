# Scripts

This folder contains helper scripts for building and applying the Cutiemon English patch.

## Files

| Script | Description |
|--------|-------------|
| `build_patch.sh` | Generates the patch file from the translated source files. |
| `apply_patch.sh` | Convenience wrapper to apply the patch to a base ROM/file. |

## Usage

### Build the patch
```bash
bash scripts/build_patch.sh <base_file> <translated_file> <output_patch>
```

### Apply the patch
```bash
bash scripts/apply_patch.sh <base_file> <patch_file> <output_file>
```

> **Note:** `xdelta3` must be installed on your system to use these scripts.
> Install with: `sudo apt install xdelta3` (Debian/Ubuntu) or `brew install xdelta` (macOS).
