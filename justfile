# List just recipes
default:
    @just --list

# Check code-quality and validate flake evaluation
check:
    statix check . --ignore ".direnv,result,result-*"
    nix flake check

# Diff current system profile against last build generation
diff:
    @echo "--- Comparing current system with build result ---"
    nvd diff /run/current-system result/

# Format all Nix files
fmt:
    nix fmt

# Inspect flake
inspect:
  nix-inspect --expr 'builtins.getFlake "{{justfile_directory()}}"'

# Update all flake inputs and test evaluation
update:
    nix flake update
    just check

# Test NixOS configuration
test:
    nh os test .

# Build NixOS configuration
build:
    nh os build .

# Switch to new NixOS configuration
switch:
    nh os switch .

# Deploy NixOS configuration to remote host
deploy host:
  nh os switch --target-host {{host}} .#{{host}}
