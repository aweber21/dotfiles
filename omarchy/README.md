# dotstow example

A minimal, **package-agnostic** wrapper around GNU `stow` that also manages a
marked "include" block inside target config files.

> This is an example meant to be copied/adapted for your own dotfiles repo.

## Why

GNU Stow has **no hook/exec mechanism**, so you can't make `stow` automatically
edit config files. The pattern here is: always use the wrapper (not raw `stow`)
so stowing and include-line management happen as one command.

## Layout

```text
dotfiles/
  dotstow                 # the only script (generic)
  <package>/
    .dotstow              # manifest: which file to patch + how
    <files to stow...>    # mirrored into $HOME by stow
```

## Manifest format (`.dotstow`)

Each entry is a small block of lines. **Everything from line 4 onward is the
content inserted verbatim** (so multi-line includes just work).

```text
<target>            (line 1: path relative to $HOME, or absolute/~)
<comment_prefix>    (line 2: e.g. #, --, //, ;)
<comment_suffix>    (line 3: e.g. --> ; leave EMPTY for normal line comments)
<content>           (line 4+: inserted verbatim; can be multiple lines)
```

Separate multiple entries in the same manifest with a line containing only `---`.

### Template (copy/paste)

```text
.dotstow manifest
line 1: target          path to patch (relative to $HOME, or absolute / ~)
line 2: comment_prefix  line-comment token:  #   --   //   ;
line 3: comment_suffix  closing token (leave EMPTY for normal comments; e.g. -->)
line 4+: content        inserted verbatim (multi-line OK)
separate multiple entries with a line containing only: ---
```

## Usage

Run from the dotfiles repo root:

```sh
./dotstow install <package>   # stow package, then insert include block(s)
./dotstow remove  <package>   # remove include block(s), then unstow package
./dotstow status  <package>   # show whether the block(s) are present
./dotstow install all         # all packages that have a .dotstow manifest
```

`DOTSTOW_TARGET` overrides the stow target (defaults to `$HOME`):

```sh
DOTSTOW_TARGET=/tmp/fakehome ./dotstow status <package>
```

## What it does

On **install** it:
1. runs `stow --ignore='^/\.dotstow$' -d <repo> -t $HOME <pkg>` (symlinks your files)
2. appends a marked block to each target config (idempotent, backs up first)

The inserted block looks like:

```text
# >>> dotstow:<pkg>:<id>:begin >>>
<your content lines>
# <<< dotstow:<pkg>:<id>:end <<<
```

(The comment markers use the prefix/suffix you specify in the manifest.)

On **remove** it removes that exact marked block, then `stow -D` the package.
The marker includes a per-target id, so multiple entries per package don't collide.

## Notes / gotchas

- **No stow hooks exist** — always use `./dotstow`, not raw `stow`, or the
  include block won't be managed.
- **Idempotent** — re-running `install` won't duplicate the block.
- **Backups** — before inserting/removing, the target is copied to
  `<file>.bak.dotstow`.
- **Order** — install = stow then insert (so the required file exists).
  remove = un-insert then unstow (so you don't leave a dangling include).
- **Config refresh/reset tools** — if a tool rewrites a config to defaults, it
  may drop the inserted block. The stowed custom file remains; just re-run
  `./dotstow install <package>`.
- **No-include formats** — configs with no comment/include mechanism (e.g. plain
  JSON) can't use this paradigm; don't add a manifest for them.
- **Don't touch system-owned defaults** — keep customizations in `~/.config/` and
  your dotfiles repo.

## Adapting it

- Add a new package = add a folder + `.dotstow` + your config file(s). (No per-package ignore file needed — the wrapper passes `--ignore` for `.dotstow`.)
- Add a second target for the same package by adding another `---`-separated
  entry to `.dotstow`.
- The script is the only place to change if you want different marker/behavior.
