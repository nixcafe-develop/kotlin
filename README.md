# Kotlin template

Nix flake template for Kotlin projects, built with [purr](https://flakehub.com/f/nixcafe/purr) and [git-hooks.nix](https://flakehub.com/f/cachix/git-hooks.nix). Part of [develop-templates](https://github.com/nixcafe/develop-templates).

## Setup

Initialize in the current directory:

```bash
nix flake init -t "github:nixcafe/develop-templates#kotlin" --refresh
```

Or add the registry alias once:

```bash
nix registry add beans "github:nixcafe/develop-templates"
nix flake init -t beans#kotlin
```

`beans` is already registered if you use [cattery-modules](https://github.com/nixcafe/cattery-modules).

Or create a GitHub repo directly from this template:

```bash
gh repo create my-kotlin-project --template nixcafe-develop/kotlin --clone
```

Enter the dev shell:

```bash
nix develop
```

If you use direnv, run `direnv allow` instead. `.envrc` runs `use flake`.

No `flake.lock` is checked into the template. The first `nix develop` generates one.

## Tools

- `graalvm-ce`: JDK used by the Kotlin compiler and Gradle
- `kotlin`: Kotlin compiler overridden to use the GraalVM JRE
- `gradle`: overridden to use the GraalVM JDK
- `nixfmt`, `deadnix`, `statix`: enabled as git pre-commit hooks and available in the shell
- `nix fmt`: formats Nix files with `nixfmt-tree`

## Commands

```bash
nix develop          # open the dev shell
direnv allow         # load the shell with direnv
nix fmt              # format Nix files
nix flake check      # run pre-commit checks
kotlin -version      # check Kotlin compiler version
gradle --version     # check Gradle and JVM versions
```

## Customization

### Change the JDK

Edit `jdk` in `develop/shells/default/default.nix`:

```nix
jdk = pkgs.jdk21;
```

Both `kotlin` and `gradle` derive from `jdk`, so they switch with it.

### Add pre-commit hooks

Edit `develop/checks/git-hooks/default.nix`. `nixfmt`, `deadnix`, and `statix` are enabled by default. Uncomment the `ktlint` hook (and add `pkgs` to the module header) or add other hooks from [git-hooks.nix](https://github.com/cachix/git-hooks.nix):

```nix
{ inputs, pkgs, system, ... }:
inputs.git-hooks.lib.${system}.run {
  src = ../../..;

  hooks = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;

    ktlint = {
      enable = true;
      name = "ktlint";
      entry = "${pkgs.ktlint}/bin/ktlint --format";
      files = "\\.kts?$";
    };
  };
}
```

The shell hook installs active hooks whenever you enter the dev shell.

## Layout

```text
.
├── flake.nix
├── .envrc
├── .gitignore
├── statix.toml
└── develop/
    ├── checks/git-hooks/default.nix
    └── shells/default/default.nix
```
