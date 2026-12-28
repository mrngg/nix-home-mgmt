# nix-home-mgmt
Personal Home Manager configurations for macOS

## Apply
```sh
home-manager switch --flake .#mrng -b backup
```

## Update
Build before committing, so a broken nixpkgs revision never reaches `main`:
```sh
nix flake update
home-manager build --flake .#mrng   # creates ./result; delete it afterwards
home-manager switch --flake .#mrng -b backup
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
