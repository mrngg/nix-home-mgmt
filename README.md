# nix-home-mgmt
Personal Home Manager configurations for macOS and Linux

| Configuration | Platform |
|---|---|
| `default-aarch64-darwin` | macOS on Apple Silicon |
| `default-aarch64-linux` | Linux on ARM |
| `default-x86_64-linux` | Linux on x86 |

The commands below use `default-aarch64-darwin`; on Linux, replace it with the matching name.
If the username is `mrng`, the name can be left out: `--flake .` picks the default configuration for the current system.
If the username is not `mrng` or the home directory is not the usual one, add an entry to `homeConfigurations` in `flake.nix`.

## Prepare a Linux machine
- In WSL, enable systemd.
- On distributions based on Red Hat, put `IgnoreUnknown GSSAPIKexAlgorithms` at the top of `~/.ssh/config`. The SSH client from Nixpkgs may otherwise reject `/etc/ssh/ssh_config`.
- Import the GPG secret key for Linux, and add its public key to GitHub. Commits fail without a key.
- After the first switch, make zsh the login shell.
- On servers, run `sudo loginctl enable-linger <username>`, so that the weekly garbage collection also runs while you are logged out.

## Apply
```sh
home-manager switch --flake .#default-aarch64-darwin -b backup
```

## Update
Build before committing, so a broken nixpkgs revision never reaches `main`:
```sh
nix flake update
home-manager build --flake .#default-aarch64-darwin   # creates ./result; delete it afterwards
home-manager switch --flake .#default-aarch64-darwin -b backup
git commit -am "nix flake update"
```
If the build fails, go back to the last committed lock file:
```sh
git restore --source=HEAD --staged --worktree flake.lock
```

## Roll back
List the generations, then run the `activate` script of the one you want:
```sh
home-manager generations
/nix/store/<hash>-home-manager-generation/activate
```
Generations older than 30 days are garbage collected weekly.
