# Katenary Nix Package

Nix package for [Katenary](https://repo.katenary.io/Katenary/katenary) - Convert docker and podman compose to a configurable Helm Chart.

## Installation

```bash
# Install directly
nix profile install github:jakubvokoun/katenary-nix

# Or run without installing
nix run github:jakubvokoun/katenary-nix

# Build locally (flakes)
nix build

# Build locally (traditional)
nix-build
```

## Package Details

- **Version**: 3.0.0
- **Source**: https://repo.katenary.io/Katenary/katenary
- **License**: MIT

## Usage

Once installed, use katenary to convert Docker Compose files to Helm charts:

```bash
katenary convert docker-compose.yml
```

Or run directly without installing:

```bash
nix run github:jakubvokoun/katenary-nix -- convert -c docker-compose.yml -o ./charts
```

For more usage information, see the [official documentation](https://repo.katenary.io/Katenary/katenary).

## Building from Source

The package uses `buildGoModule` for building with the following optimizations:

- Static compilation (CGO_ENABLED=0)
- Tests are disabled (`doCheck = false`) as they require additional dependencies like `helm`
- Uses proper Go module vendoring

## Files

- `default.nix`: Main package definition
- `flake.nix`: Nix flakes support with package and app definitions
- `README.md`: This documentation

## TODO

- [ ] Remove `doCheck = false;` by adding helm dependency for tests
- [ ] Update vendorHash when dependencies change
- [ ] Add proper version handling instead of hardcoded 3.0.0

## Notes

- **Version**: 3.0.0 from releases/3.0.0 tag
- **Static Binary**: Yes, CGO disabled for portability
- **Tests**: Disabled during build (require helm dependency)
- **Platforms**: Linux, macOS, FreeBSD, Windows
- **Dependencies**: Only requires Go toolchain for building
- **Development**: No development shells provided - package focused on distribution