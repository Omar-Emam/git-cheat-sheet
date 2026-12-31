# The Complete Git Cheat Sheet

Git commands from first commit to plumbing, each with a short description, the options worth knowing, and examples you can copy.

**In a hurry?** See the one-page quick version: [view it](docs/git-quick-reference.png) or [download the PDF](https://github.com/Omar-Emam/git-cheat-sheet/raw/main/docs/git-quick-reference.pdf) to print.

**How to read this**

- `<angle brackets>` are values you replace. `[square brackets]` are optional.
- ⚠️ means the command can discard work or rewrite history. Read the description first.
- 🧪 means experimental: the behaviour may change between Git versions.
- Version notes such as *(2.23+)* show the minimum Git version. Check yours with `git --version`.
- Full documentation for anything here: `git help <command>`. Quick option list: `git <command> -h`.

## Table of Contents

**Start here**
- [Everyday Commands](#everyday-commands)
- [Core Concepts](#core-concepts)
- [Install and Get Help](#install-and-get-help)
- [Configuration](#configuration)

**Daily work**
- [Create and Clone Repositories](#create-and-clone-repositories)
- [Check Status](#check-status)
- [Stage Changes](#stage-changes)
- [Commit](#commit)
- [Remove, Move and Clean Files](#remove-move-and-clean-files)
- [Ignore Files](#ignore-files)
- [Branches](#branches)
- [Merge](#merge)
- [Resolve Conflicts](#resolve-conflicts)
- [Stash](#stash)
- [Remotes](#remotes)
- [Fetch and Pull](#fetch-and-pull)
- [Push](#push)
- [Tags](#tags)

**Inspect**
- [History and Log](#history-and-log)
- [Diff](#diff)
- [Search and Blame](#search-and-blame)
- [Bisect](#bisect)
- [Selecting Revisions](#selecting-revisions)

**Change history**
- [Undo Changes](#undo-changes)
- [Rebase](#rebase)
- [Cherry-pick](#cherry-pick)
- [Rewrite History](#rewrite-history)
- [Reflog and Recovery](#reflog-and-recovery)

**Advanced**
- [Worktrees](#worktrees)
- [Submodules](#submodules)
- [Subtree](#subtree)
- [Large Repositories](#large-repositories)
- [Git LFS](#git-lfs)
- [Patches and Email](#patches-and-email)
- [Archive and Bundle](#archive-and-bundle)
- [Notes, Replace and Trailers](#notes-replace-and-trailers)
- [Hooks](#hooks)
- [Attributes](#attributes)
- [Signing and Verification](#signing-and-verification)
- [Credentials and SSH](#credentials-and-ssh)
- [Maintenance and Integrity](#maintenance-and-integrity)
- [Debugging Git](#debugging-git)

**Reference**
- [Plumbing Commands](#plumbing-commands)
- [Server and Transport Commands](#server-and-transport-commands)
- [Other Version Control Systems](#other-version-control-systems)
- [GUI Tools](#gui-tools)
- [Special Files and Refs](#special-files-and-refs)
- [Workflows](#workflows)
- [Oops, How Do I Fix This](#oops-how-do-i-fix-this)
- [Useful Aliases](#useful-aliases)
- [Deprecated Commands](#deprecated-commands)

---

## Everyday Commands

The commands that cover most days.

| Command | Description |
|---|---|
| `git clone <url>` | Copy a remote repository to your machine |
| `git status` | See what changed |
| `git switch -c <branch>` | Create a branch and move to it |
| `git add <file>` | Stage a file for the next commit |
| `git commit -m "message"` | Save staged changes |
| `git pull` | Get and integrate remote changes |
| `git push` | Upload your commits |
| `git log --oneline --graph` | View compact history |
| `git diff` | See unstaged changes |
| `git restore <file>` | ⚠️ Discard unstaged changes in a file |

```bash
# A typical feature, start to finish
git switch main
git pull
git switch -c feature/login
# ...edit files...
git add .
git commit -m "Add login page"
git push -u origin feature/login
```

---

## Core Concepts

| Term | Meaning |
|---|---|
| Working tree | The files you see and edit on disk |
| Index (staging area) | The snapshot being prepared for the next commit |
| Repository (`.git`) | The database of all commits, branches and tags |
| Remote | Another copy of the repository, usually on a server |
| Commit | A snapshot of the project plus author, date, message and parent(s) |
| Branch | A movable pointer to a commit |
| Tag | A pointer to a commit that normally never moves |
| `HEAD` | Where you are now: usually the tip of the current branch |
| Detached HEAD | `HEAD` points directly at a commit instead of a branch |
| Upstream | The remote branch your local branch tracks |
| Fast-forward | Moving a branch pointer ahead without a merge commit |

**How changes move between areas**

```mermaid
sequenceDiagram
    participant W as Working tree
    participant I as Index (staging)
    participant L as Local repository
    participant R as Remote
    W->>I: git add
    I->>L: git commit
    L->>R: git push
    R->>L: git fetch
    R->>W: git pull (fetch + merge or rebase)
    L->>I: git restore --staged
    I->>W: git restore
```

**File states**

| State | Meaning |
|---|---|
| Untracked | Git sees the file but has never recorded it |
| Modified | Tracked and changed, not staged |
| Staged | Marked to go into the next commit |
| Committed | Stored in the repository |
| Ignored | Matches a `.gitignore` rule |

**File lifecycle**

```mermaid
stateDiagram-v2
    [*] --> Untracked: create file
    Untracked --> Staged: git add
    Staged --> Committed: git commit
    Committed --> Modified: edit file
    Modified --> Staged: git add
    Staged --> Modified: git restore --staged
    Modified --> Committed: git restore
    Committed --> Untracked: git rm --cached, then commit
```

**Object types**

| Type | Stores |
|---|---|
| blob | File contents |
| tree | A directory listing (names, modes, blobs, other trees) |
| commit | A tree, parent commit(s) and metadata |
| tag | An annotated tag: target, tagger, message, optional signature |

**How refs and objects connect**

```mermaid
flowchart LR
    HEAD --> main["branch: main"]
    main --> C2["commit C2"]
    v1["tag: v1.0"] --> C1["commit C1"]
    C2 -->|parent| C1
    C2 --> T["tree: project root"]
    T --> B1["blob: README.md"]
    T --> S["tree: src/"]
    S --> B2["blob: app.js"]
```

---

## Install and Get Help

| Command | Description |
|---|---|
| `sudo apt install git` | Install on Debian/Ubuntu |
| `sudo dnf install git` | Install on Fedora/RHEL |
| `brew install git` | Install on macOS with Homebrew |
| `winget install --id Git.Git -e` | Install on Windows |
| `git --version` | Show the installed version |
| `git version --build-options` | Show version plus build details |
| `git help <command>` | Open the full manual page |
| `git <command> -h` | Print a short option summary |
| `git help -a` | List all commands |
| `git help -g` | List concept guides |
| `git help -c` | List all configuration variables |

**Global options** go before the command name:

| Option | Description |
|---|---|
| `git -C <path> <command>` | Run as if started in `<path>` |
| `git -c <key>=<value> <command>` | Set a config value for one command only |
| `git --no-pager <command>` | Print output without a pager |
| `git --git-dir=<path>` | Use a specific `.git` directory |
| `git --work-tree=<path>` | Use a specific working tree |
| `git --bare` | Treat the repository as bare |
| `git --no-optional-locks` | Avoid optional locks (useful in background scripts) |
| `git --literal-pathspecs` | Treat paths literally, with no wildcards |

```bash
git -C ~/projects/app status
git -c user.name="CI Bot" -c user.email="ci@example.com" commit -m "Automated commit"
git --no-pager log -5 --oneline
```

---

## Configuration

**Scopes** (later ones override earlier ones)

| Scope | Flag | Typical location |
|---|---|---|
| System | `--system` | `/etc/gitconfig` |
| Global (user) | `--global` | `~/.gitconfig` or `~/.config/git/config` |
| Local (repository) | `--local` (default when writing) | `.git/config` |
| Worktree | `--worktree` | `.git/config.worktree` |
| Command | `git -c` | One command only |

**Commands**

| Command | Description |
|---|---|
| `git config --global <key> <value>` | Set a value |
| `git config <key>` | Read a value |
| `git config --get-all <key>` | Read every value of a multi-value key |
| `git config --add <key> <value>` | Add another value without replacing |
| `git config --unset <key>` | Remove a value |
| `git config --unset-all <key>` | Remove every value of a key |
| `git config --remove-section <name>` | Remove a whole section |
| `git config --rename-section <old> <new>` | Rename a section |
| `git config --list` | List all settings in effect |
| `git config --list --show-origin --show-scope` | List settings with the file and scope they come from |
| `git config --global --edit` | Open the config file in your editor |
| `git config --type=bool <key>` | Read and validate a value as a type |
| `git config list` / `get` / `set` / `unset` / `edit` | Newer subcommand style *(2.46+)* |
| `git var -l` | List Git's logical variables |
| `git var GIT_EDITOR` | Show which editor Git will use |

**Recommended first setup**

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor "code --wait"     # or vim, nano...
git config --global pull.rebase true               # or false to merge
```

**Useful settings**

| Setting | Effect |
|---|---|
| `push.autoSetupRemote true` | First `git push` sets the upstream automatically *(2.37+)* |
| `push.default simple` | Push the current branch to its same-named upstream (default) |
| `push.followTags true` | Push annotated tags with their commits |
| `fetch.prune true` | Drop stale remote-tracking branches on every fetch |
| `pull.ff only` | Refuse a pull that is not a fast-forward |
| `rebase.autoStash true` | Stash and reapply local changes around a rebase |
| `rebase.autoSquash true` | Honour `fixup!` commits in interactive rebases |
| `rebase.updateRefs true` | Move stacked branches along with a rebase *(2.38+)* |
| `merge.conflictStyle zdiff3` | Show the common ancestor in conflicts *(2.35+)* |
| `rerere.enabled true` | Remember conflict resolutions and reuse them |
| `diff.algorithm histogram` | Often gives more readable diffs |
| `diff.colorMoved zebra` | Colour moved lines differently |
| `commit.verbose true` | Show the diff in the commit message editor |
| `branch.sort -committerdate` | List recent branches first |
| `tag.sort version:refname` | Sort tags as versions |
| `help.autocorrect prompt` | Offer to run the command you mistyped |
| `column.ui auto` | Show lists in columns |
| `core.autocrlf input` | Convert CRLF to LF on commit (macOS/Linux) |
| `core.autocrlf true` | Check out CRLF, commit LF (Windows) |
| `core.excludesFile <path>` | Set a global ignore file |
| `core.fsmonitor true` | Speed up `status` in large repositories |
| `safe.directory <path>` | Trust a repository owned by another user |
| `url.<base>.insteadOf <other>` | Rewrite URLs |

```bash
# Always use SSH for GitHub, even when a URL is HTTPS
git config --global url."git@github.com:".insteadOf "https://github.com/"
```

**Different identity per folder** in `~/.gitconfig`:

```ini
[includeIf "gitdir:~/work/"]
    path = ~/.gitconfig-work
```

---

## Create and Clone Repositories

| Command | Description |
|---|---|
| `git init` | Turn the current folder into a repository |
| `git init <dir>` | Create a repository in a new folder |
| `git init -b <branch>` | Choose the first branch name *(2.28+)* |
| `git init --bare` | Create a repository with no working tree (for servers) |
| `git init --template=<dir>` | Use a template directory |
| `git init --object-format=sha256` | Use SHA-256 object IDs |
| `git clone <url>` | Copy a repository |
| `git clone <url> <dir>` | Clone into a named folder |
| `git clone -b <branch> <url>` | Clone and check out a branch or tag |
| `git clone --single-branch <url>` | Fetch only one branch |
| `git clone --depth <n> <url>` | Shallow clone: only the last `n` commits |
| `git clone --shallow-since=<date> <url>` | Shallow clone from a date |
| `git clone --filter=blob:none <url>` | Partial clone: download file contents on demand |
| `git clone --sparse <url>` | Start with only top-level files checked out |
| `git clone --recurse-submodules <url>` | Clone with submodules |
| `git clone --bare <url>` | Clone without a working tree |
| `git clone --mirror <url>` | Clone every ref, for backup or migration |
| `git clone -o <name> <url>` | Name the remote something other than `origin` |
| `git clone --no-checkout <url>` | Clone without checking out files |
| `git clone --reference <repo> <url>` | Borrow objects from a local repository |
| `git clone -j <n> --recurse-submodules <url>` | Clone submodules in parallel |

```bash
git clone https://github.com/user/repo.git
git clone git@github.com:user/repo.git my-folder
git clone --depth 1 --branch v2.0 https://github.com/user/repo.git

# Publish an existing folder to a new, empty GitHub repository
git init -b main
git add .
git commit -m "Initial commit"
git remote add origin git@github.com:user/repo.git
git push -u origin main
```

---

## Check Status

| Command | Description |
|---|---|
| `git status` | Show staged, unstaged and untracked files |
| `git status -s` | Short format |
| `git status -sb` | Short format with branch information |
| `git status --ignored` | Include ignored files |
| `git status -uno` | Hide untracked files |
| `git status -uall` | List every untracked file, not just folders |
| `git status --porcelain=v2` | Stable output for scripts |
| `git status --show-stash` | Show how many stashes exist |

**Short format codes** (left column = index, right column = working tree)

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| `M` | Modified | `R` | Renamed |
| `A` | Added | `C` | Copied |
| `D` | Deleted | `U` | Unmerged (conflict) |
| `??` | Untracked | `!!` | Ignored |

```text
$ git status -sb
## main...origin/main [ahead 1]
M  staged.txt
 M unstaged.txt
MM both.txt
?? new.txt
```

---

## Stage Changes

| Command | Description |
|---|---|
| `git add <file>` | Stage a file |
| `git add .` | Stage everything under the current folder |
| `git add -A` | Stage everything in the repository, including deletions |
| `git add -u` | Stage changes to tracked files only |
| `git add -p` | Choose hunks interactively |
| `git add -i` | Interactive menu |
| `git add -e` | Edit the diff before staging |
| `git add -N <file>` | Mark a new file as "to be added" so it shows in `git diff` |
| `git add -f <file>` | Add an ignored file |
| `git add -n .` | Dry run |
| `git add --chmod=+x <file>` | Stage a file as executable |
| `git add --renormalize .` | Reapply line-ending rules to tracked files |
| `git stage <file>` | Synonym for `git add` |
| `git restore --staged <file>` | Unstage, keeping your edits *(2.23+)* |

**Keys inside `git add -p`**

| Key | Action | Key | Action |
|---|---|---|---|
| `y` | Stage this hunk | `s` | Split into smaller hunks |
| `n` | Skip this hunk | `e` | Edit the hunk by hand |
| `a` | Stage this and the rest of the file | `j` / `k` | Next / previous undecided hunk |
| `d` | Skip this and the rest of the file | `/` | Search hunks by regex |
| `q` | Quit | `?` | Help |

```bash
git add src/ README.md
git add '*.js'          # quotes let Git expand the pattern, including subfolders
git add -p src/app.js   # stage part of a file
```

---

## Commit

| Command | Description |
|---|---|
| `git commit` | Commit staged changes and open the editor |
| `git commit -m "<msg>"` | Commit with a message |
| `git commit -m "<title>" -m "<body>"` | Title and body as separate paragraphs |
| `git commit -a` | Stage all tracked changes, then commit |
| `git commit -am "<msg>"` | Same, with a message |
| `git commit -p` | Pick hunks, then commit |
| `git commit <file> -m "<msg>"` | Commit only the named file |
| `git commit --amend` | ⚠️ Replace the last commit |
| `git commit --amend --no-edit` | ⚠️ Add staged changes to the last commit, keep its message |
| `git commit --amend --reset-author` | ⚠️ Replace the last commit using your current identity |
| `git commit --fixup=<commit>` | Create a commit to be squashed into an earlier one |
| `git commit --fixup=reword:<commit>` | Create a commit that will only change a message |
| `git commit --squash=<commit>` | Like fixup, but combines messages |
| `git commit --allow-empty -m "<msg>"` | Commit with no changes (for example, to trigger CI) |
| `git commit -v` | Show the diff in the editor |
| `git commit -F <file>` | Read the message from a file |
| `git commit -C <commit>` | Reuse another commit's message and author |
| `git commit -t <file>` | Start from a message template |
| `git commit --author="Name <email>"` | Set a different author |
| `git commit --date="<date>"` | Set the author date |
| `git commit -s` | Add a `Signed-off-by` line |
| `git commit -S` | Sign the commit |
| `git commit --trailer "<key>: <value>"` | Add a trailer such as `Co-authored-by` |
| `git commit -n` | Skip the `pre-commit` and `commit-msg` hooks |
| `git commit --dry-run` | Show what would be committed |

```bash
git commit -m "Fix crash when the cart is empty"

# Forgot a file? Add it to the last commit (only if not pushed yet)
git add forgotten.txt
git commit --amend --no-edit

# Credit a co-author
git commit -m "Add search" --trailer "Co-authored-by: Sara <sara@example.com>"
```

**Good messages**

```text
Short summary in the imperative, about 50 characters

Explain what changed and why, wrapped at about 72 characters.

Fixes #123
```

**Conventional Commits** (a popular convention, not part of Git): `type(scope): description`

| Type | Use for | Type | Use for |
|---|---|---|---|
| `feat` | New feature | `test` | Tests |
| `fix` | Bug fix | `build` | Build system, dependencies |
| `docs` | Documentation | `ci` | CI configuration |
| `style` | Formatting only | `chore` | Other maintenance |
| `refactor` | Restructuring, same behaviour | `perf` | Performance |

---

## Remove, Move and Clean Files

| Command | Description |
|---|---|
| `git rm <file>` | Delete a file and stage the deletion |
| `git rm --cached <file>` | Stop tracking a file but keep it on disk |
| `git rm -r <dir>` | Remove a folder |
| `git rm -f <file>` | ⚠️ Remove even with uncommitted changes |
| `git rm -n <file>` | Dry run |
| `git mv <old> <new>` | Rename or move a file |
| `git mv -f <old> <new>` | ⚠️ Overwrite the destination |
| `git clean -n` | Preview which untracked files would go |
| `git clean -f` | ⚠️ Delete untracked files |
| `git clean -fd` | ⚠️ Delete untracked files and folders |
| `git clean -fdx` | ⚠️ Also delete ignored files (`.env`, `node_modules`...) |
| `git clean -fdX` | ⚠️ Delete only ignored files |
| `git clean -i` | Choose interactively |
| `git clean -fd -e <pattern>` | ⚠️ Clean, except matching files |

> Files removed by `git clean` were never in Git, so Git cannot bring them back. Always run `-n` first.

```bash
# Stop tracking a file you committed by mistake
git rm --cached .env
echo ".env" >> .gitignore
git add .gitignore
git commit -m "Stop tracking .env"

# Change only the letter case of a name on Windows or macOS
git mv readme.md temp.md && git mv temp.md README.md
```

---

## Ignore Files

| Location | Scope |
|---|---|
| `.gitignore` | Shared with everyone; can exist in any folder |
| `.git/info/exclude` | This clone only |
| `core.excludesFile` | All your repositories (default `~/.config/git/ignore`) |

| Pattern | Matches |
|---|---|
| `*.log` | Any `.log` file, in any folder |
| `/build` | `build` next to this `.gitignore` only |
| `build/` | Any folder named `build` |
| `docs/*.pdf` | PDFs directly inside `docs` |
| `docs/**/*.pdf` | PDFs at any depth under `docs` |
| `**/temp` | `temp` at any depth |
| `file?.txt` | `file1.txt`, `fileA.txt`... |
| `[abc].txt` | `a.txt`, `b.txt` or `c.txt` |
| `!keep.log` | Exception: do not ignore this |
| `\#file` | A name starting with `#` |
| `# text` | Comment |

| Command | Description |
|---|---|
| `git check-ignore -v <file>` | Show which rule ignores a file |
| `git ls-files -i -o --exclude-standard` | List ignored files |
| `git ls-files -i -c --exclude-standard` | List tracked files that match an ignore rule |
| `git update-index --skip-worktree <file>` | Hide local edits to a tracked file |
| `git update-index --no-skip-worktree <file>` | Undo the above |
| `git update-index --assume-unchanged <file>` | Performance hint: skip checking a file |
| `git update-index --no-assume-unchanged <file>` | Undo the above |

```gitignore
# Dependencies and builds
node_modules/
dist/
__pycache__/

# Secrets
.env
!.env.example

# Keep an otherwise empty folder
logs/*
!logs/.gitkeep
```

> Ignore rules do not affect files that are already tracked. Use `git rm --cached` first.

---

## Branches

**List**

| Command | Description |
|---|---|
| `git branch` | List local branches |
| `git branch -r` | List remote-tracking branches |
| `git branch -a` | List both |
| `git branch -v` | Include the last commit |
| `git branch -vv` | Include upstream and ahead/behind counts |
| `git branch --show-current` | Print the current branch name |
| `git branch --list '<pattern>'` | Filter by pattern |
| `git branch --merged [<commit>]` | Branches already merged |
| `git branch --no-merged [<commit>]` | Branches not merged yet |
| `git branch --contains <commit>` | Branches that include a commit |
| `git branch --sort=-committerdate` | Most recent first |

**Create and switch**

| Command | Description |
|---|---|
| `git branch <name>` | Create a branch without switching |
| `git branch <name> <start>` | Create from a commit, tag or branch |
| `git switch <name>` | Switch branch *(2.23+)* |
| `git switch -c <name>` | Create and switch |
| `git switch -c <name> <start>` | Create from a starting point and switch |
| `git switch -C <name>` | ⚠️ Create, or reset if it exists |
| `git switch -` | Go back to the previous branch |
| `git switch --detach <commit>` | Look at a commit without a branch |
| `git switch --orphan <name>` | Start a branch with no history |
| `git switch -m <name>` | Carry local changes over with a merge |
| `git switch --discard-changes <name>` | ⚠️ Switch and drop local changes |
| `git switch --track origin/<name>` | Create a local branch that tracks a remote one |
| `git checkout <name>` | Older way to switch |
| `git checkout -b <name>` | Older way to create and switch |

**Detached HEAD:** commits made here belong to no branch until you create one.

![Saving commits made in detached HEAD](images/detached-head.svg)

**Manage**

| Command | Description |
|---|---|
| `git branch -m <new>` | Rename the current branch |
| `git branch -m <old> <new>` | Rename another branch |
| `git branch -c <old> <new>` | Copy a branch |
| `git branch -d <name>` | Delete if merged |
| `git branch -D <name>` | ⚠️ Delete even if not merged |
| `git branch -dr origin/<name>` | Delete a remote-tracking ref locally |
| `git branch -f <name> <commit>` | ⚠️ Move a branch to a commit |
| `git branch -u origin/<name>` | Set the upstream |
| `git branch --unset-upstream` | Remove the upstream |
| `git branch --edit-description` | Describe a branch |
| `git show-branch` | Compare branches and their commits |

```bash
git switch -c hotfix/typo main

# Rename a branch locally and on the remote
git branch -m old-name new-name
git push -u origin new-name
git push origin --delete old-name

# Delete local branches already merged into main (Bash)
git branch --merged main --format='%(refname:short)' | grep -vx 'main' | xargs -r git branch -d
```

---

## Merge

**Merge commit:** both lines of history are kept and joined.

![A merge commit joining main and feature](images/merge-commit.svg)

**Fast-forward:** `main` has no new commits, so its pointer just moves ahead.

![Fast-forward merge before and after](images/fast-forward.svg)

**Squash merge:** all the feature work lands on `main` as one new commit.

![Squash merge creating a single commit](images/squash-merge.svg)

| Command | Description |
|---|---|
| `git merge <branch>` | Merge a branch into the current one |
| `git merge --no-ff <branch>` | Always create a merge commit |
| `git merge --ff-only <branch>` | Merge only if a fast-forward is possible |
| `git merge --squash <branch>` | Stage all changes as one, without committing |
| `git merge --no-commit <branch>` | Merge but stop before committing |
| `git merge -m "<msg>" <branch>` | Set the merge message |
| `git merge -X ours <branch>` | On conflict, prefer your side |
| `git merge -X theirs <branch>` | On conflict, prefer their side |
| `git merge -X ignore-space-change <branch>` | Ignore whitespace differences |
| `git merge -s ours <branch>` | ⚠️ Record a merge but ignore all their changes |
| `git merge --autostash <branch>` | Stash local changes around the merge |
| `git merge --allow-unrelated-histories <branch>` | Merge projects with no common ancestor |
| `git merge <a> <b>` | Octopus merge of several branches |
| `git merge --continue` | Finish after resolving conflicts |
| `git merge --abort` | Cancel and return to the state before the merge |
| `git merge --quit` | Forget the merge, leave files as they are |
| `git merge-base <a> <b>` | Find the common ancestor |
| `git merge-tree --write-tree <a> <b>` | Try a merge without touching your files *(2.38+)* |

**Strategies** (`-s`): `ort` (default), `recursive` (now a synonym for `ort` in recent versions), `resolve`, `octopus`, `ours`, `subtree`.

```bash
git switch main
git merge --no-ff feature/login

# Combine a whole branch into one commit
git merge --squash feature/login
git commit -m "Add login"
```

---

## Resolve Conflicts

```text
<<<<<<< HEAD
your version
=======
their version
>>>>>>> feature/login
```

| Command | Description |
|---|---|
| `git status` | List conflicted files |
| `git diff --name-only --diff-filter=U` | Print only conflicted file names |
| `git diff` | Show the conflicts |
| `git log --merge -p <file>` | Commits from both sides that touched the file |
| `git restore --ours <file>` | Take the "ours" version |
| `git restore --theirs <file>` | Take the "theirs" version |
| `git restore --merge <file>` | ⚠️ Recreate the conflict markers and start over |
| `git restore --conflict=diff3 <file>` | ⚠️ Recreate the markers and include the ancestor |
| `git show :1:<file>` | Common ancestor version |
| `git show :2:<file>` | "Ours" version |
| `git show :3:<file>` | "Theirs" version |
| `git mergetool` | Open a visual merge tool |
| `git mergetool --tool=<tool>` | Use a specific tool |
| `git mergetool --tool-help` | List available tools |
| `git merge-file <current> <base> <other>` | Three-way merge of plain files |
| `git rerere` | Reuse recorded resolutions (needs `rerere.enabled`) |
| `git rerere status` | Files being recorded |
| `git rerere diff` | Show the current resolution state |
| `git rerere forget <path>` | Forget a recorded resolution |

```bash
# 1. Edit the files and remove the markers
# 2. Stage the results
git add <resolved-files>
# 3. Continue whichever operation was running
git merge --continue        # or: git rebase --continue / git cherry-pick --continue
```

> During a **rebase**, "ours" is the branch you are rebasing onto and "theirs" is your own commit. It is the reverse of a merge.

---

## Stash

Park unfinished work, do something else, then bring it back.

![Stashing work to handle an urgent fix](images/stash.svg)

| Command | Description |
|---|---|
| `git stash` | Shelve tracked changes |
| `git stash push -m "<msg>"` | Stash with a description |
| `git stash -u` | Include untracked files |
| `git stash -a` | Include untracked and ignored files |
| `git stash push <path>` | Stash only some files |
| `git stash -p` | Choose hunks |
| `git stash -S` | Stash only staged changes *(2.35+)* |
| `git stash -k` | Stash, but leave staged changes in place |
| `git stash list` | List stashes |
| `git stash show` | Summarise the latest stash |
| `git stash show -p stash@{1}` | Show a stash as a diff |
| `git stash show -u` | Include its untracked files |
| `git stash pop` | Apply the latest stash and remove it |
| `git stash apply stash@{1}` | Apply a stash and keep it |
| `git stash pop --index` | Restore the staged state too |
| `git stash branch <name>` | Create a branch from a stash |
| `git stash drop stash@{1}` | ⚠️ Delete one stash |
| `git stash clear` | ⚠️ Delete all stashes |
| `git stash create` | Make a stash commit without storing it (scripts) |
| `git stash store <commit>` | Store a commit made by `create` |
| `git stash export --to-ref <ref>` | Export stashes so they can be pushed *(2.51+)* |
| `git stash import <commit>` | Import exported stashes *(2.51+)* |

```bash
git stash push -u -m "WIP: login form"
git switch main
# ...urgent fix...
git switch feature/login
git stash pop
```

---

## Remotes

| Command | Description |
|---|---|
| `git remote` | List remotes |
| `git remote -v` | List remotes with URLs |
| `git remote add <name> <url>` | Add a remote |
| `git remote add -f <name> <url>` | Add and fetch immediately |
| `git remote show <name>` | Show details, tracked branches and status |
| `git remote rename <old> <new>` | Rename a remote |
| `git remote remove <name>` | Remove a remote |
| `git remote get-url <name>` | Print the URL |
| `git remote set-url <name> <url>` | Change the URL |
| `git remote set-url --add --push <name> <url>` | Add a push URL |
| `git remote set-head <name> --auto` | Update the remote's default branch |
| `git remote set-branches <name> <branch>` | Choose which branches are tracked |
| `git remote prune <name>` | Remove stale remote-tracking branches |
| `git remote update` | Fetch from all remotes |
| `git ls-remote <remote>` | List the refs on a remote without fetching |

```bash
# Switch from HTTPS to SSH
git remote set-url origin git@github.com:user/repo.git

# Push to two servers at once
git remote set-url --add --push origin git@github.com:user/repo.git
git remote set-url --add --push origin git@gitlab.com:user/repo.git
```

---

## Fetch and Pull

`fetch` downloads without changing your files. `pull` is `fetch` followed by a merge or rebase.

```mermaid
flowchart LR
    R[("Remote<br/>main")] -->|git fetch| T["origin/main<br/>(remote-tracking)"]
    T -->|git merge or git rebase| L["main<br/>(your branch)"]
    R ==>|"git pull = both steps"| L
```

| Command | Description |
|---|---|
| `git fetch` | Download from the default remote |
| `git fetch <remote> <branch>` | Fetch one branch |
| `git fetch --all` | Fetch from all remotes |
| `git fetch -p` | Also remove stale remote-tracking branches |
| `git fetch -t` | Fetch all tags |
| `git fetch --prune-tags` | ⚠️ Remove local tags missing on the remote (with `--prune`) |
| `git fetch --depth <n>` | Limit history |
| `git fetch --deepen <n>` | Get `n` more commits of a shallow clone |
| `git fetch --unshallow` | Get the full history |
| `git fetch --dry-run` | Preview |
| `git fetch -j <n>` | Fetch in parallel |
| `git fetch origin <src>:<dst>` | Fetch into a chosen local branch |
| `git pull` | Fetch and integrate |
| `git pull --rebase` | Replay your commits on top of the remote |
| `git pull --rebase=interactive` | Same, interactively |
| `git pull --no-rebase` | Integrate with a merge |
| `git pull --ff-only` | Succeed only on a fast-forward |
| `git pull --autostash` | Stash local changes around the pull |
| `git pull <remote> <branch>` | Pull a specific branch |

**When both sides have new commits**

![git pull with merge compared with rebase](images/pull-merge-vs-rebase.svg)

```bash
# See what is new before integrating it
git fetch
git log --oneline HEAD..@{u}

# Update local main without leaving your branch
git fetch origin main:main

# Check out GitHub pull request 42
git fetch origin pull/42/head:pr-42
git switch pr-42
```

---

## Push

| Command | Description |
|---|---|
| `git push` | Push the current branch to its upstream |
| `git push -u origin <branch>` | Push and set the upstream |
| `git push <remote> <local>:<remote-branch>` | Push to a different name |
| `git push origin HEAD` | Push the current branch under its own name |
| `git push --all` | Push all branches |
| `git push --tags` | Push all tags |
| `git push origin <tag>` | Push one tag |
| `git push --follow-tags` | Push commits and their annotated tags |
| `git push origin --delete <branch>` | ⚠️ Delete a remote branch or tag |
| `git push --force-with-lease` | ⚠️ Overwrite, only if nobody else pushed since your last fetch |
| `git push --force-with-lease --force-if-includes` | ⚠️ Stricter version of the above *(2.30+)* |
| `git push --force` | ⚠️ Overwrite the remote unconditionally |
| `git push --prune` | ⚠️ Delete remote branches with no local match |
| `git push --mirror` | ⚠️ Make the remote identical, deleting extras |
| `git push --atomic` | Update all refs or none |
| `git push -o <option>` | Send a push option to the server |
| `git push --no-verify` | Skip the `pre-push` hook |
| `git push -n` | Dry run |

```bash
git push -u origin feature/login

# After rewriting your own branch
git push --force-with-lease

# Send everything except the newest commit
git push origin HEAD~1:feature/login
```

> Prefer `--force-with-lease` to `--force`, and avoid either on shared branches.

---

## Tags

Tags mark releases. Older versions can be patched on their own release branch.

![Tagged releases and a backported fix](images/release-tags.svg)

| Command | Description |
|---|---|
| `git tag` | List tags |
| `git tag -l "v1.*"` | List by pattern |
| `git tag -n` | List with the first line of the message |
| `git tag --sort=-v:refname` | Newest version first |
| `git tag <name>` | Create a lightweight tag |
| `git tag -a <name> -m "<msg>"` | Create an annotated tag (best for releases) |
| `git tag -a <name> <commit>` | Tag an older commit |
| `git tag -s <name> -m "<msg>"` | Create a signed tag |
| `git tag -v <name>` | Verify a signed tag |
| `git tag -f <name>` | ⚠️ Move an existing tag |
| `git tag -d <name>` | Delete locally |
| `git tag --contains <commit>` | Tags that include a commit |
| `git tag --points-at <commit>` | Tags on exactly that commit |
| `git show <tag>` | Show a tag and its commit |
| `git describe` | Name a commit from the nearest annotated tag |
| `git describe --tags --abbrev=0` | Print the latest reachable tag |
| `git describe --tags --always --dirty` | Build-friendly version string |

```bash
git tag -a v1.2.0 -m "Release 1.2.0"
git push origin v1.2.0

# Delete a tag everywhere
git tag -d v1.2.0
git push origin --delete v1.2.0
```

---

## History and Log

**Format**

| Command | Description |
|---|---|
| `git log` | Show history |
| `git log --oneline` | One line per commit |
| `git log --graph --oneline --all` | Draw every branch |
| `git log -p` | Include diffs |
| `git log --stat` | Include changed files and line counts |
| `git log --shortstat` | Only the totals |
| `git log --name-only` | Include file names |
| `git log --name-status` | Include file names and change type |
| `git log --decorate` | Show branch and tag names |
| `git log --date=relative` | Relative dates (also `iso`, `short`, `format:...`) |
| `git log --pretty=format:"<fmt>"` | Custom format |
| `git log --show-signature` | Check signatures |
| `git log --reverse` | Oldest first |

**Filter**

| Command | Description |
|---|---|
| `git log -<n>` | Last `n` commits |
| `git log --author="<name>"` | By author |
| `git log --committer="<name>"` | By committer |
| `git log --since="2 weeks ago"` | After a date |
| `git log --until="2025-01-31"` | Before a date |
| `git log --grep="<text>"` | Message contains text |
| `git log -i --grep="<text>"` | Same, ignoring case |
| `git log --invert-grep --grep="<text>"` | Message does not contain text |
| `git log -S "<string>"` | Commits that changed how often a string appears |
| `git log -G "<regex>"` | Commits whose diff matches a regex |
| `git log -- <path>` | Commits touching a path |
| `git log --follow -- <file>` | Follow a file through renames |
| `git log -L <start>,<end>:<file>` | History of a line range |
| `git log -L :<function>:<file>` | History of a function |
| `git log --merges` | Only merges |
| `git log --no-merges` | Skip merges |
| `git log --first-parent` | Follow only the main line |
| `git log --diff-filter=D -- <path>` | Commits that deleted files |
| `git log <a>..<b>` | In `b` but not in `a` |
| `git log <a>...<b>` | In either, but not both |
| `git log --left-right <a>...<b>` | Same, marking which side |
| `git log --cherry-pick --right-only <a>...<b>` | Skip commits already picked |

**Format placeholders**

| Code | Meaning | Code | Meaning |
|---|---|---|---|
| `%H` / `%h` | Full / short hash | `%s` | Subject |
| `%an` / `%ae` | Author name / email | `%b` | Body |
| `%cn` / `%ce` | Committer name / email | `%d` / `%D` | Refs, with / without brackets |
| `%ad` / `%ar` | Author date / relative | `%p` / `%P` | Short / full parent hashes |
| `%cd` / `%cr` | Commit date / relative | `%G?` | Signature status |
| `%C(red)` / `%C(reset)` | Colours | `%n` | New line |

**Related commands**

| Command | Description |
|---|---|
| `git show <commit>` | Show a commit and its diff |
| `git show <commit>:<file>` | Show a file as it was in a commit |
| `git show --stat <commit>` | Show only the changed files |
| `git shortlog -sn` | Commits per author |
| `git shortlog -sne --all` | Include emails and all branches |
| `git cherry -v <upstream>` | List your commits not yet upstream (`+`) |
| `git last-modified -- <path>` | 🧪 Last commit that changed each path *(2.52+)* |

```bash
git log --graph --pretty=format:'%C(yellow)%h%C(reset) %C(green)(%cr)%C(reset) %s %C(blue)<%an>%C(reset)%C(auto)%d'

# What did I do this week?
git log --author="$(git config user.name)" --since="1 week ago" --oneline --all

# When was this function name added or removed?
git log -S "calculateTotal" --oneline

# Export history as CSV-like text
git log --pretty=format:'%h,%an,%ad,"%s"' --date=short > history.csv
```

---

## Diff

| Command | Compares |
|---|---|
| `git diff` | Working tree with index (unstaged) |
| `git diff --staged` | Index with last commit (same as `--cached`) |
| `git diff HEAD` | Working tree with last commit |
| `git diff <commit>` | Working tree with a commit |
| `git diff <a> <b>` | Two commits or branches |
| `git diff <a>...<b>` | `b` with the point where it left `a` (what a pull request shows) |
| `git diff --merge-base <branch>` | Your work since leaving `<branch>` |
| `git diff -- <path>` | Only one path |
| `git diff <a>:<file1> <b>:<file2>` | Two files in different commits |
| `git diff --no-index <file1> <file2>` | Any two files, even outside Git |

| Option | Description |
|---|---|
| `--stat` | Summary per file |
| `--numstat` | Added and deleted counts, script-friendly |
| `--shortstat` | Totals only |
| `--name-only` / `--name-status` | File names, optionally with change type |
| `--word-diff` | Word-level differences |
| `--color-words` | Word-level, colours only |
| `-w` | Ignore all whitespace |
| `-b` | Ignore changes in the amount of whitespace |
| `--ignore-blank-lines` | Ignore blank-line changes |
| `-U<n>` | Show `n` lines of context |
| `-W` | Show whole functions as context |
| `-M` / `-C` | Detect renames / copies |
| `--color-moved` | Highlight moved blocks |
| `--diff-filter=ACDMRTU` | Limit by change type |
| `--patience` / `--histogram` / `--minimal` | Choose the diff algorithm |
| `--check` | Warn about whitespace errors and conflict markers |
| `--exit-code` / `--quiet` | Return 1 if there are differences |
| `--binary` | Produce a patch that includes binary files |
| `--submodule=diff` | Show changes inside submodules |

| Related command | Description |
|---|---|
| `git difftool` | View differences in an external tool |
| `git difftool -d` | Compare whole folders |
| `git range-diff <old-range> <new-range>` | Compare two versions of a commit series |
| `git range-diff @{u}...HEAD` | See what a rebase changed compared with the pushed version |

```bash
git diff main...feature/login --stat
git diff HEAD~3 HEAD -- src/
git diff --staged --check
git diff > my-changes.patch
```

---

## Search and Blame

| Command | Description |
|---|---|
| `git grep "<text>"` | Search tracked files |
| `git grep -n "<text>"` | Show line numbers |
| `git grep -i "<text>"` | Ignore case |
| `git grep -w "<word>"` | Whole words only |
| `git grep -l "<text>"` | File names only |
| `git grep -c "<text>"` | Matches per file |
| `git grep -E "<regex>"` | Extended regular expressions |
| `git grep -P "<regex>"` | Perl-compatible expressions |
| `git grep -C 3 "<text>"` | Show context |
| `git grep -p "<text>"` | Show the enclosing function |
| `git grep -e "<a>" --and -e "<b>"` | Lines containing both |
| `git grep "<text>" <commit>` | Search an older version |
| `git grep "<text>" -- '*.py'` | Limit to file types |
| `git blame <file>` | Who last changed each line |
| `git blame -L 10,20 <file>` | Only some lines |
| `git blame -L :<function> <file>` | Only a function |
| `git blame -w <file>` | Ignore whitespace changes |
| `git blame -M <file>` | Detect lines moved within a file |
| `git blame -C -C <file>` | Detect lines copied from other files |
| `git blame <commit> -- <file>` | Blame as of a commit |
| `git blame --ignore-rev <commit> <file>` | Skip a commit, such as a mass reformat |
| `git blame --ignore-revs-file <list> <file>` | Skip a list of commits |
| `git blame --reverse <start>..<end> <file>` | Find when lines last existed |
| `git annotate <file>` | Like `blame`, with a different format |

```bash
git grep -n "TODO" -- '*.js'

# Search every commit in history (slow on large repositories)
git rev-list --all | xargs git grep -n "api_key"

# Ignore formatting commits by default (GitHub also reads this file name)
git config blame.ignoreRevsFile .git-blame-ignore-revs
```

---

## Bisect

Find the commit that introduced a bug with a binary search.

![Bisect narrowing nine commits down to the first bad one](images/bisect.svg)

| Command | Description |
|---|---|
| `git bisect start` | Begin |
| `git bisect start <bad> <good>` | Begin with known commits |
| `git bisect bad [<commit>]` | Mark as broken |
| `git bisect good [<commit>]` | Mark as working |
| `git bisect skip` | This commit cannot be tested |
| `git bisect run <command>` | Test automatically |
| `git bisect log` | Show the steps so far |
| `git bisect replay <file>` | Replay a saved log |
| `git bisect visualize` | Show the remaining suspects |
| `git bisect terms` | Show the terms in use |
| `git bisect start --term-old=<t> --term-new=<t>` | Use custom terms, such as `fast` / `slow` |
| `git bisect start --first-parent` | Test only the main line |
| `git bisect reset` | Finish and return to where you started |

```bash
git bisect start HEAD v1.0
git bisect run npm test
git bisect reset
```

> For `run`, exit code 0 means good, 125 means skip, and 1–127 (except 125) means bad.

---

## Selecting Revisions

`~` walks back through first parents. `^` chooses which parent of a merge.

```mermaid
flowchart RL
    H["HEAD<br/>(merge commit)"] -->|first parent| P1["HEAD~1 = HEAD^1"]
    H -->|second parent| P2["HEAD^2"]
    P1 --> G1["HEAD~2 = HEAD^1^1"]
    P2 --> G2["HEAD^2~1"]
```

| Syntax | Meaning |
|---|---|
| `HEAD` or `@` | Current commit |
| `a1b2c3d` | Commit by (short) hash |
| `main`, `v1.0`, `origin/main` | Branch, tag, remote-tracking branch |
| `HEAD~1` or `HEAD~` | Parent |
| `HEAD~3` | Three generations back, following first parents |
| `HEAD^1`, `HEAD^2` | First, second parent of a merge |
| `@{u}` or `@{upstream}` | Upstream of the current branch |
| `@{push}` | Where the branch would be pushed |
| `@{-1}` or `-` | Previously checked-out branch (`-` works in some commands only) |
| `HEAD@{2}` | Where `HEAD` was two moves ago (reflog) |
| `main@{yesterday}` | Where `main` was yesterday (reflog) |
| `:/fix bug` | Most recent commit whose message matches |
| `HEAD^{/fix bug}` | Same, searching from `HEAD` |
| `v1.0^{commit}` | The commit a tag points to |
| `HEAD^{tree}` | The commit's tree |
| `HEAD:path/file` | A file in a commit |
| `:path/file` | A file in the index |
| `A..B` | Reachable from B, not from A |
| `A...B` | Reachable from either, not both |
| `^A B` | Same as `A..B` |
| `A^@` | All parents of A |
| `A^!` | Only A itself |

> In PowerShell, quote revisions with braces: `'@{u}'`. In Windows `cmd`, `^` is an escape character, so use `HEAD~1` instead.

**Pathspecs**

| Pattern | Meaning |
|---|---|
| `'*.js'` | All `.js` files, recursively |
| `':(exclude)*.md'` or `':!*.md'` | Everything except |
| `':(top)src'` or `':/src'` | From the repository root |
| `':(icase)readme*'` | Ignore case |
| `':(glob)src/*.js'` | `*` does not cross folders |

```bash
git diff main -- . ':!package-lock.json'
git add -- ':!secrets/'
```

---

## Undo Changes

**Which one do I need?**

```mermaid
flowchart TD
    Q1{"Is it committed?"}
    Q1 -->|No| Q2{"Is it staged?"}
    Q1 -->|Yes| Q3{"Already pushed<br/>or shared?"}
    Q2 -->|"No, discard edits"| A["⚠️ git restore FILE"]
    Q2 -->|"Yes, just unstage"| B["git restore --staged FILE"]
    Q3 -->|Yes| C["git revert COMMIT"]
    Q3 -->|No| Q4{"Keep the changes?"}
    Q4 -->|"Yes, staged"| D["git reset --soft HEAD~1"]
    Q4 -->|"Yes, unstaged"| E["git reset HEAD~1"]
    Q4 -->|"No, delete them"| F["⚠️ git reset --hard HEAD~1"]
```

| I want to... | Command |
|---|---|
| Discard unstaged edits in a file | ⚠️ `git restore <file>` |
| Unstage a file | `git restore --staged <file>` |
| Discard staged and unstaged edits | ⚠️ `git restore --staged --worktree <file>` |
| Undo the last commit, keep changes staged | `git reset --soft HEAD~1` |
| Undo the last commit, keep changes unstaged | `git reset HEAD~1` |
| Undo the last commit and its changes | ⚠️ `git reset --hard HEAD~1` |
| Undo a commit that was already pushed | `git revert <commit>` |

**restore** *(2.23+)*

| Command | Description |
|---|---|
| `git restore <file>` | ⚠️ Restore from the index |
| `git restore .` | ⚠️ Discard all unstaged changes under this folder |
| `git restore --staged <file>` | Unstage |
| `git restore --source=<commit> <file>` | ⚠️ Get a file from another commit |
| `git restore -p <file>` | ⚠️ Discard selected hunks |
| `git checkout -- <file>` | ⚠️ Older way to discard edits |
| `git checkout <commit> -- <file>` | ⚠️ Older way to get and stage a file from a commit |

**reset**

![What soft, mixed and hard reset do](images/reset.svg)

| Command | Moves branch | Resets index | Resets files |
|---|---|---|---|
| `git reset --soft <commit>` | Yes | No | No |
| `git reset --mixed <commit>` (default) | Yes | Yes | No |
| ⚠️ `git reset --hard <commit>` | Yes | Yes | Yes |
| `git reset --keep <commit>` | Yes | Yes | Yes, but stops if it would lose local changes |
| ⚠️ `git reset --merge <commit>` | Yes | Yes | Yes, keeping unstaged changes |

| Command | Description |
|---|---|
| `git reset <file>` | Unstage a file |
| `git reset -p` | Unstage selected hunks |
| `git reset --hard origin/main` | ⚠️ Make the branch match the remote exactly |

**revert**

![Reverting a commit with a new commit](images/revert.svg)

| Command | Description |
|---|---|
| `git revert <commit>` | Create a commit that undoes another |
| `git revert <old>..<new>` | Revert a range (`<old>` itself is not included) |
| `git revert -n <commit>` | Apply without committing |
| `git revert --no-edit <commit>` | Use the default message |
| `git revert -m 1 <merge>` | Revert a merge, keeping parent 1 |
| `git revert --continue` / `--skip` / `--abort` / `--quit` | Control a revert in progress |

```bash
# Combine the last 3 commits into one
git reset --soft HEAD~3
git commit -m "Add complete feature"

# Bring back one file from two commits ago
git restore --source=HEAD~2 config.yml
```

> `reset` rewrites history: use it on local commits. `revert` adds to history: safe on shared branches.

---

## Rebase

Your commits are recreated on top of the new base, giving a straight history.

![Rebase before and after](images/rebase.svg)

**Interactive rebase** lets you combine, drop and reorder commits before sharing them.

![Interactive rebase combining and dropping commits](images/interactive-rebase.svg)

**`--onto`** moves a branch from one base to another.

![Moving a feature branch from develop to main](images/rebase-onto.svg)

| Command | Description |
|---|---|
| `git rebase <base>` | ⚠️ Replay your commits on top of `<base>` |
| `git rebase -i <base>` | ⚠️ Edit, reorder, squash or drop commits |
| `git rebase -i HEAD~<n>` | ⚠️ Edit the last `n` commits |
| `git rebase -i --root` | ⚠️ Include the very first commit |
| `git rebase --onto <new> <old> <branch>` | ⚠️ Move the commits after `<old>` onto `<new>` |
| `git rebase -i --autosquash <base>` | ⚠️ Place `fixup!` / `squash!` commits automatically |
| `git rebase --autostash <base>` | ⚠️ Stash local changes around the rebase |
| `git rebase --update-refs <base>` | ⚠️ Move stacked branches too *(2.38+)* |
| `git rebase --rebase-merges <base>` | ⚠️ Keep merge commits |
| `git rebase --keep-base <base>` | ⚠️ Clean up without moving to the newest base |
| `git rebase -x "<cmd>" <base>` | ⚠️ Run a command after each commit |
| `git rebase -X theirs <base>` | ⚠️ On conflict, prefer your commits |
| `git rebase --reapply-cherry-picks <base>` | ⚠️ Keep commits already upstream |
| `git rebase --committer-date-is-author-date <base>` | ⚠️ Keep the original dates |
| `git rebase --continue` | Go on after resolving a conflict |
| `git rebase --skip` | ⚠️ Drop the current commit and go on |
| `git rebase --abort` | Cancel and go back |
| `git rebase --quit` | Stop, leaving `HEAD` where it is |
| `git rebase --edit-todo` | Change the plan during a rebase |
| `git rebase --show-current-patch` | Show the commit being applied |

**Interactive actions**

| Action | Short | Effect |
|---|---|---|
| `pick` | `p` | Keep the commit |
| `reword` | `r` | Keep it, change the message |
| `edit` | `e` | Pause here to change it |
| `squash` | `s` | Merge into the previous commit, combine messages |
| `fixup` | `f` | Merge into the previous commit, discard this message |
| `exec` | `x` | Run a shell command |
| `break` | `b` | Pause |
| `drop` | `d` | Remove the commit |
| `label` / `reset` / `merge` | `l` / `t` / `m` | Recreate merges |
| `update-ref` | `u` | Move a branch to this point |

```bash
# Update a feature branch
git fetch origin
git rebase origin/main

# Fix an older commit neatly
git add .
git commit --fixup=a1b2c3d
git rebase -i --autosquash a1b2c3d~1

# Branch was started from "develop" but should start from "main"
git rebase --onto main develop feature/login
```

> **Golden rule:** do not rebase commits that other people have already built on.

---

## Cherry-pick

Copy one commit to another branch. The copy gets a new hash.

![Cherry-picking a fix from main to release](images/cherry-pick.svg)

| Command | Description |
|---|---|
| `git cherry-pick <commit>` | Copy a commit onto the current branch |
| `git cherry-pick <a> <b>` | Copy several |
| `git cherry-pick <a>..<b>` | Copy a range, not including `a` |
| `git cherry-pick <a>^..<b>` | Copy a range, including `a` |
| `git cherry-pick -x <commit>` | Record the original hash in the message |
| `git cherry-pick -n <commit>` | Apply without committing |
| `git cherry-pick -e <commit>` | Edit the message |
| `git cherry-pick -s <commit>` | Add a `Signed-off-by` line |
| `git cherry-pick -m 1 <merge>` | Pick a merge commit relative to parent 1 |
| `git cherry-pick --continue` / `--skip` / `--abort` / `--quit` | Control a cherry-pick in progress |

```bash
# Bring a fix from main to a release branch
git switch release/1.x
git cherry-pick -x a1b2c3d
```

---

## Rewrite History

> ⚠️ Everything here changes commit hashes. Back up first and coordinate with anyone who uses the repository.

| Command | Description |
|---|---|
| `git commit --amend` | ⚠️ Change the last commit |
| `git rebase -i <base>` | ⚠️ Change several commits |
| `git history reword <commit>` | 🧪⚠️ Change an older message *(2.54+)* |
| `git history split <commit>` | 🧪⚠️ Split a commit in two *(2.54+)* |
| `git history fixup <commit>` | 🧪⚠️ Add staged changes to an older commit *(2.55+)* |
| `git history squash <range>` | 🧪⚠️ Fold a range into one commit (recent versions) |
| `git history drop <commit>` | 🧪⚠️ Remove a commit (recent versions) |
| `git history <subcommand> --dry-run` | 🧪 Show the ref updates without making them |
| `git replay --onto <new> <range>` | 🧪⚠️ Replay commits without a working tree; whether it moves refs or only prints the updates depends on the version *(2.44+)* |
| `git filter-repo ...` | ⚠️ Rewrite a whole repository. Separate tool, [recommended by the Git project](https://git-scm.com/docs/git-filter-branch) |
| `git filter-branch ...` | ⚠️ Older built-in tool: slow and easy to misuse |

```bash
# git-filter-repo is installed separately, for example: pip install git-filter-repo
# Run it in a fresh clone

git filter-repo --path secrets.txt --invert-paths      # remove a file from all history
git filter-repo --path src/ --path docs/               # keep only these folders
git filter-repo --subdirectory-filter packages/api     # turn a folder into its own repository
git filter-repo --strip-blobs-bigger-than 50M          # remove large files
git filter-repo --replace-text replacements.txt        # replace secrets in file contents
```

> **Leaked a password or key?** Revoke it first. Rewriting history does not remove it from forks, clones or caches.

---

## Reflog and Recovery

The reflog records where your branches and `HEAD` have been. It is local, and entries expire: by default after 90 days, or 30 days for commits no longer reachable from the branch tip.

| Command | Description |
|---|---|
| `git reflog` | Show where `HEAD` has been |
| `git reflog show <branch>` | Show a branch's movements |
| `git reflog --date=iso` | Show times |
| `git log -g` | Reflog in log format |
| `git reflog expire --expire=now --all` | ⚠️ Erase the recovery history |
| `git reflog delete <ref>@{<n>}` | ⚠️ Delete one entry |
| `git fsck --lost-found` | Find commits and files nothing points to |
| `git reset --hard ORIG_HEAD` | ⚠️ Undo the last merge, reset or rebase, if nothing has replaced `ORIG_HEAD` since |

![Recovering lost commits from the reflog](images/reflog-recovery.svg)

```bash
# Undo a bad reset
git reflog
git reset --hard HEAD@{1}

# Recover a deleted branch
git reflog                        # find its last commit
git branch recovered a1b2c3d

# Look for a dropped stash
git fsck --no-reflogs --unreachable | grep commit
git stash apply <hash>
```

---

## Worktrees

Check out several branches at once in separate folders.

| Command | Description |
|---|---|
| `git worktree add <path> <branch>` | Check out a branch in a new folder |
| `git worktree add -b <new> <path> <start>` | Create a branch in a new folder |
| `git worktree add --detach <path> <commit>` | Check out a commit |
| `git worktree list` | List worktrees |
| `git worktree move <path> <new-path>` | Move one |
| `git worktree lock <path> --reason "<why>"` | Protect from pruning |
| `git worktree unlock <path>` | Remove the lock |
| `git worktree remove <path>` | Delete a clean worktree |
| `git worktree remove -f <path>` | ⚠️ Delete even with changes |
| `git worktree prune` | Clean up records of deleted folders |
| `git worktree repair` | Fix links after moving folders by hand |

```bash
git worktree add ../app-hotfix -b hotfix/crash main
cd ../app-hotfix
# ...fix, commit, push...
cd -
git worktree remove ../app-hotfix
```

---

## Submodules

Keep another repository inside yours, pinned to a specific commit.

| Command | Description |
|---|---|
| `git submodule add <url> <path>` | Add a submodule |
| `git submodule add -b <branch> <url> <path>` | Add and record a branch to follow |
| `git submodule init` | Register the submodules in `.gitmodules` |
| `git submodule update` | Check out the recorded commits |
| `git submodule update --init --recursive` | Set up everything after a clone |
| `git submodule update --remote` | Move to the newest upstream commit |
| `git submodule update --remote --merge` | Same, merging your local changes |
| `git submodule status` | Show the recorded commits |
| `git submodule summary` | Summarise changes |
| `git submodule foreach '<command>'` | Run a command in each |
| `git submodule sync --recursive` | Apply URL changes from `.gitmodules` |
| `git submodule set-url <path> <url>` | Change the URL |
| `git submodule set-branch -b <branch> <path>` | Change the followed branch |
| `git submodule deinit <path>` | Unregister and empty its folder |
| `git submodule absorbgitdirs` | Move a submodule's `.git` into the parent |
| `git config submodule.recurse true` | Make most commands include submodules |

```bash
git submodule add https://github.com/user/lib.git libs/lib
git commit -m "Add lib submodule"

# Remove a submodule completely
git submodule deinit -f libs/lib
git rm -f libs/lib
rm -rf .git/modules/libs/lib
git commit -m "Remove lib submodule"
```

---

## Subtree

Copy another repository into a folder, without the extra steps submodules need. `git subtree` ships with Git as a contributed command and may be a separate package on some systems.

| Command | Description |
|---|---|
| `git subtree add --prefix=<dir> <url> <ref> --squash` | Add a project in a folder |
| `git subtree pull --prefix=<dir> <url> <ref> --squash` | Update it |
| `git subtree push --prefix=<dir> <url> <ref>` | Send your changes back |
| `git subtree split --prefix=<dir> -b <branch>` | Extract a folder's history to a branch |
| `git subtree merge --prefix=<dir> <commit>` | Merge an already fetched commit |

```bash
# Publish a build folder to GitHub Pages
git subtree push --prefix=dist origin gh-pages
```

---

## Large Repositories

| Command | Description |
|---|---|
| `git sparse-checkout set <dir>...` | Check out only these folders |
| `git sparse-checkout add <dir>` | Include another folder |
| `git sparse-checkout list` | Show the current selection |
| `git sparse-checkout reapply` | Apply the rules again |
| `git sparse-checkout disable` | Restore the full checkout |
| `git clone --filter=blob:none <url>` | Skip file contents until needed |
| `git clone --filter=tree:0 <url>` | Skip folders too (suits short-lived CI jobs) |
| `git backfill` | Download missing file contents in batches *(2.49+)* |
| `git backfill --sparse` | Same, only for the sparse-checkout folders |
| `git repo structure` | 🧪 Count and measure the repository's contents *(2.52+)* |
| `git repo info --all` | 🧪 Show repository properties |
| `scalar clone <url>` | Clone with large-repository settings *(2.38+)* |
| `scalar register` | Apply those settings to an existing repository |
| `scalar list` | List registered repositories |
| `scalar run <task>` | Run a maintenance task |
| `scalar reconfigure -a` | Refresh the settings everywhere |
| `scalar unregister` | Stop managing a repository |
| `scalar diagnose` | Collect diagnostic information |
| `scalar delete <dir>` | ⚠️ Delete a registered repository |

```bash
# Get only one folder of a monorepo
git clone --filter=blob:none --sparse https://github.com/user/monorepo.git
cd monorepo
git sparse-checkout set apps/web packages/ui
```

---

## Git LFS

Store large files outside normal history. LFS is a separate extension: [git-lfs.com](https://git-lfs.com).

| Command | Description |
|---|---|
| `git lfs install` | Set up LFS for your user |
| `git lfs track "*.psd"` | Manage a file type with LFS |
| `git lfs untrack "*.psd"` | Stop managing it |
| `git lfs ls-files` | List LFS files |
| `git lfs status` | Show LFS changes |
| `git lfs pull` | Download LFS files |
| `git lfs fetch --all` | Download LFS files for all refs |
| `git lfs prune` | Delete old local copies |
| `git lfs migrate info` | Find file types that use the most space |
| `git lfs migrate import --include="*.zip"` | ⚠️ Rewrite history to move files to LFS |
| `git lfs lock <file>` / `unlock <file>` | Lock a file while editing |

```bash
git lfs install
git lfs track "*.mp4"
git add .gitattributes video.mp4
git commit -m "Add video with LFS"
```

---

## Patches and Email

| Command | Description |
|---|---|
| `git diff > <file>.patch` | Save changes as a patch |
| `git apply <file>.patch` | Apply a patch to your files |
| `git apply --check <file>.patch` | Test whether it applies |
| `git apply --stat <file>.patch` | Summarise it |
| `git apply -R <file>.patch` | Undo it |
| `git apply --index <file>.patch` | Apply and stage |
| `git apply --3way <file>.patch` | Fall back to a three-way merge |
| `git apply --reject <file>.patch` | Apply what fits, save the rest as `.rej` |
| `git format-patch <base>` | One patch file per commit |
| `git format-patch -1 <commit>` | A single commit |
| `git format-patch --cover-letter -v2 <base>` | Version 2 of a series, with an introduction |
| `git format-patch <base> --stdout > <file>` | Everything in one file |
| `git am <file>.patch` | Apply as commits, keeping author and message |
| `git am -3 <file>.patch` | Use a three-way merge if needed |
| `git am --continue` / `--skip` / `--abort` | Control an `am` in progress |
| `git send-email <files>` | Send patches by email |
| `git send-email --dry-run <files>` | Preview without sending |
| `git imap-send < <mbox>` | Upload patches to an IMAP drafts folder |
| `git request-pull <start> <url> <end>` | Write a pull request summary for email |
| `git mailinfo` / `git mailsplit` | Helpers that parse mail for `git am` |
| `git quiltimport` | Apply a quilt patch series |

```bash
# Move commits between machines without a server
git format-patch origin/main --stdout > work.patch
git am work.patch                 # on the other machine
```

> A GitHub trick: add `.patch` or `.diff` to a commit or pull request URL to get its patch.

---

## Archive and Bundle

| Command | Description |
|---|---|
| `git archive -o <file>.zip HEAD` | Export a snapshot without `.git` |
| `git archive --format=tar.gz --prefix=<dir>/ -o <file> <tag>` | Export inside a top-level folder |
| `git archive HEAD <path> -o <file>` | Export one folder |
| `git archive -l` | List formats |
| `git bundle create <file> --all` | Pack a whole repository into one file |
| `git bundle create <file> <range>` | Pack only some commits |
| `git bundle verify <file>` | Check a bundle |
| `git bundle list-heads <file>` | List its refs |
| `git clone <file> <dir>` | Clone from a bundle |

```bash
git archive --prefix=app-1.0/ -o app-1.0.zip v1.0

# Back up a repository to one file, then restore it
git bundle create backup.bundle --all
git clone backup.bundle restored-repo
```

---

## Notes, Replace and Trailers

| Command | Description |
|---|---|
| `git notes add -m "<text>" <commit>` | Attach a note without changing the commit |
| `git notes append -m "<text>" <commit>` | Add to a note |
| `git notes show <commit>` | Read a note |
| `git notes edit <commit>` | Edit a note |
| `git notes list` | List notes |
| `git notes copy <from> <to>` | Copy a note |
| `git notes remove <commit>` | Delete a note |
| `git notes merge <ref>` | Merge notes |
| `git notes prune` | Remove notes for commits that no longer exist |
| `git push origin refs/notes/commits` | Share notes (not pushed by default) |
| `git replace <object> <replacement>` | Show one object in place of another |
| `git replace --edit <object>` | Edit an object and use the result |
| `git replace --graft <commit> <parent>` | Pretend a commit has different parents |
| `git replace -l` / `-d <object>` | List / delete replacements |
| `git interpret-trailers --parse <file>` | Read trailers from a message |
| `git interpret-trailers --trailer "<k>: <v>" <file>` | Add a trailer |

```bash
git notes add -m "Deployed to production" v1.2.0^{commit}
git log -1 --show-notes v1.2.0
```

---

## Hooks

Scripts in `.git/hooks/` that run on Git events. They must be executable and are not shared by cloning.

| Hook | Runs | Can stop the action? |
|---|---|---|
| `pre-commit` | Before a commit is made | Yes |
| `prepare-commit-msg` | Before the editor opens | Yes |
| `commit-msg` | After the message is written | Yes |
| `post-commit` | After a commit | No |
| `pre-merge-commit` | Before a merge commit | Yes |
| `post-merge` | After a merge or pull | No |
| `pre-rebase` | Before a rebase | Yes |
| `post-checkout` | After `checkout` or `switch` | No |
| `post-rewrite` | After `amend` or `rebase` | No |
| `pre-push` | Before a push | Yes |
| `applypatch-msg`, `pre-applypatch`, `post-applypatch` | During `git am` | First two |
| `pre-auto-gc` | Before automatic cleanup | Yes |
| `sendemail-validate` | Before sending email | Yes |
| `fsmonitor-watchman` | When Git asks which files changed | No |
| `post-index-change` | After the index is written | No |
| `reference-transaction` | When refs are updated | In some phases |
| `pre-receive`, `update` | On the server, before accepting a push | Yes |
| `proc-receive` | On the server, for specially handled refs | Yes |
| `post-receive`, `post-update` | On the server, after a push | No |
| `push-to-checkout` | On the server, when pushing to a checked-out branch | Yes |

| Command | Description |
|---|---|
| `git config core.hooksPath <dir>` | Use a shared, versioned hooks folder |
| `git hook run <name>` | Run a hook by hand *(2.36+)* |
| `git commit --no-verify` | Skip the commit hooks |

```bash
#!/bin/sh
# .githooks/pre-commit: block commits that contain conflict markers or bad whitespace
git diff --cached --check || exit 1
```

```bash
chmod +x .githooks/pre-commit
git config core.hooksPath .githooks
```

---

## Attributes

`.gitattributes` sets how Git treats particular files.

| Rule | Effect |
|---|---|
| `* text=auto` | Normalise line endings to LF in the repository |
| `*.sh text eol=lf` | Always LF |
| `*.bat text eol=crlf` | Always CRLF in the working tree |
| `*.png binary` | Never diff, merge or convert |
| `*.py diff=python` | Better function names in diffs |
| `package-lock.json -diff` | Do not show a text diff |
| `CHANGELOG.md merge=union` | Keep both sides when merging |
| `tests/ export-ignore` | Leave out of `git archive` |
| `VERSION export-subst` | Expand `$Format:...$` in `git archive` |
| `*.psd filter=lfs diff=lfs merge=lfs -text` | Store with LFS |
| `docs/* linguist-documentation` | GitHub only: leave out of language statistics |
| `dist/* linguist-generated` | GitHub only: collapse in pull requests |

| Command | Description |
|---|---|
| `git check-attr -a <file>` | Show the attributes of a file |
| `git ls-files --eol` | Show line endings |
| `git add --renormalize .` | Apply new line-ending rules |

---

## Signing and Verification

| Command | Description |
|---|---|
| `git commit -S` | Sign a commit |
| `git tag -s <name>` | Sign a tag |
| `git verify-commit <commit>` | Check a commit's signature |
| `git verify-tag <tag>` | Check a tag's signature |
| `git log --show-signature` | Show signatures in the log |
| `git merge --verify-signatures <branch>` | Refuse to merge if the tip is not validly signed |
| `git push --signed` | Sign the push itself (the server must support it) |

```bash
# Sign with an SSH key (2.34+)
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
git config --global tag.gpgsign true

# Or sign with GPG
gpg --list-secret-keys --keyid-format=long
git config --global user.signingkey <KEY_ID>
```

> To verify SSH signatures locally, also set `gpg.ssh.allowedSignersFile`. For the "Verified" badge, add the key to GitHub as a **signing** key.

---

## Credentials and SSH

| Command | Description |
|---|---|
| `git config --global credential.helper cache` | Keep credentials in memory for 15 minutes |
| `git config --global credential.helper 'cache --timeout=3600'` | Choose how long |
| `git config --global credential.helper store` | ⚠️ Save to disk in plain text |
| `git config --global credential.helper osxkeychain` | macOS Keychain |
| `git config --global credential.helper manager` | Git Credential Manager (included with Git for Windows) |
| `git credential fill` | Look up a credential (scripts) |
| `git credential approve` | Save a working credential |
| `git credential reject` | Forget a credential |
| `git credential-cache exit` | Clear the memory cache now |
| `git credential-store --file=<path> get` | Read from a plain-text store file (the helper behind `store`) |
| `ssh-keygen -t ed25519 -C "<email>"` | Create an SSH key |
| `ssh-add ~/.ssh/id_ed25519` | Load it into the agent |
| `ssh -T git@github.com` | Test the GitHub connection |
| `git config core.sshCommand "ssh -i <key>"` | Use a specific key in this repository |

```text
# ~/.ssh/config: two GitHub accounts
Host github-work
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_work
    IdentitiesOnly yes
```

```bash
git clone git@github-work:company/repo.git
```

> GitHub does not accept account passwords for Git over HTTPS. Use a personal access token, a credential manager, or SSH.

---

## Maintenance and Integrity

| Command | Description |
|---|---|
| `git gc` | Clean up and compress |
| `git gc --aggressive` | Compress harder (slow, rarely needed) |
| `git gc --prune=now` | ⚠️ Delete unreachable objects immediately |
| `git maintenance start` | Schedule background maintenance |
| `git maintenance stop` | Stop the schedule |
| `git maintenance run` | Run it now |
| `git maintenance run --task=<task>` | Run one task, such as `commit-graph` or `prefetch` |
| `git maintenance register` / `unregister` | Add or remove this repository from the schedule |
| `git count-objects -vH` | Show object count and disk use |
| `git fsck` | Check integrity |
| `git fsck --full --strict` | Check more strictly |
| `git prune -n` | Preview unreachable objects |
| `git prune` | ⚠️ Delete them |
| `git prune-packed` | Remove loose copies of packed objects |
| `git repack -ad` | Combine everything into one pack |
| `git repack -d --geometric=2` | Combine packs gradually |
| `git pack-refs --all` | Pack refs into one file |
| `git commit-graph write --reachable` | Speed up history queries |
| `git commit-graph verify` | Check the commit-graph |
| `git multi-pack-index write` | Index several packs together |
| `git multi-pack-index verify` | Check that index |
| `git refs verify` | Check refs *(2.47+)* |
| `git refs migrate --ref-storage-format=reftable` | Change how refs are stored *(2.46+)* |
| `git refs optimize` | Same job as `pack-refs` *(2.52+)* |
| `git update-index --refresh` | Refresh cached file information |

```bash
# Find the 10 largest files in history
git rev-list --objects --all |
  git cat-file --batch-check='%(objecttype) %(objectname) %(objectsize) %(rest)' |
  awk '$1 == "blob"' | sort -k3 -n -r | head -10
```

---

## Debugging Git

| Command | Description |
|---|---|
| `GIT_TRACE=1 git <command>` | Trace what Git runs |
| `GIT_TRACE_PERFORMANCE=1 git <command>` | Show timings |
| `GIT_TRACE_PACKET=1 git <command>` | Show network protocol messages |
| `GIT_CURL_VERBOSE=1 git <command>` | Show HTTP details |
| `GIT_TRACE_SETUP=1 git <command>` | Show how the repository was found |
| `GIT_SSH_COMMAND="ssh -v" git fetch` | Debug SSH |
| `git bugreport` | Create a bug report file |
| `git diagnose` | Create a diagnostics zip *(2.38+)* |

> Trace output can contain sensitive data such as URLs or headers. Check it before sharing.

**Useful environment variables**

| Variable | Purpose |
|---|---|
| `GIT_DIR` / `GIT_WORK_TREE` | Location of the repository / working tree |
| `GIT_INDEX_FILE` | Use another index file |
| `GIT_AUTHOR_NAME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_DATE` | Author details |
| `GIT_COMMITTER_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_DATE` | Committer details |
| `GIT_EDITOR` / `GIT_SEQUENCE_EDITOR` | Editor for messages / for the rebase plan |
| `GIT_PAGER` | Pager |
| `GIT_SSH_COMMAND` | SSH command |
| `GIT_TERMINAL_PROMPT=0` | Fail instead of asking for credentials (CI) |
| `GIT_CONFIG_GLOBAL` / `GIT_CONFIG_SYSTEM` | Use other config files |
| `GIT_CEILING_DIRECTORIES` | Stop searching parent folders here |

---

## Plumbing Commands

Low-level commands for scripts and for understanding how Git works.

**Read**

| Command | Description |
|---|---|
| `git cat-file -t <object>` | Show an object's type |
| `git cat-file -s <object>` | Show its size |
| `git cat-file -p <object>` | Show its contents |
| `git cat-file --batch` | Read many objects from stdin |
| `git rev-parse <ref>` | Turn a name into a hash |
| `git rev-parse --short HEAD` | Short hash |
| `git rev-parse --abbrev-ref HEAD` | Current branch name |
| `git rev-parse --show-toplevel` | Repository root folder |
| `git rev-parse --git-dir` | Location of `.git` |
| `git rev-parse --is-inside-work-tree` | Check for a repository |
| `git rev-list <range>` | List commit hashes |
| `git rev-list --count HEAD` | Count commits |
| `git rev-list --left-right --count main...HEAD` | Count behind and ahead |
| `git ls-files` | List tracked files |
| `git ls-files -s` | Include mode, hash and stage |
| `git ls-files -o --exclude-standard` | List untracked files |
| `git ls-tree -r <commit>` | List every file in a commit |
| `git ls-tree -r --name-only <commit>` | Names only |
| `git for-each-ref` | List refs with custom formatting |
| `git show-ref` | List refs and hashes |
| `git show-ref --verify --quiet refs/heads/<name>` | Test whether a branch exists |
| `git refs list` / `git refs exists <ref>` | Newer way to list or test refs (recent versions) |
| `git symbolic-ref HEAD` | Show what `HEAD` points to |
| `git merge-base --is-ancestor <a> <b>` | Test whether `a` is an ancestor of `b` |
| `git name-rev <commit>` | Name a commit from nearby refs |
| `git format-rev --stdin-mode=<mode> --format=<fmt>` | 🧪 Format commits read from stdin (recent versions) |
| `git diff-tree <commit>` | Compare trees |
| `git diff-index <commit>` | Compare a tree with the working tree or index |
| `git diff-files` | Compare the working tree with the index |
| `git diff-pairs` | Compare pairs supplied on stdin *(2.50+)* |
| `git verify-pack -v <idx>` | List and check a pack's contents |
| `git show-index < <idx>` | Show a pack index |
| `git unpack-file <blob>` | Write a blob to a temporary file |
| `git get-tar-commit-id < <tar>` | Read the commit ID from a `git archive` tar |
| `git patch-id < <patch>` | ID of a change, regardless of line numbers |
| `git url-parse -c host <url>` | Extract part of a Git URL *(2.55+)* |

**Write**

| Command | Description |
|---|---|
| `git hash-object <file>` | Compute a file's hash |
| `git hash-object -w <file>` | Also store it |
| `git update-index --add <file>` | Add to the index |
| `git update-index --chmod=+x <file>` | Mark as executable |
| `git read-tree <tree>` | ⚠️ Load a tree into the index |
| `git write-tree` | Create a tree from the index |
| `git commit-tree <tree> -p <parent> -m "<msg>"` | Create a commit |
| `git mktree` | Create a tree from `ls-tree` text |
| `git mktag` | Create a tag object |
| `git update-ref <ref> <commit>` | ⚠️ Point a ref at a commit |
| `git update-ref -d <ref>` | ⚠️ Delete a ref |
| `git refs create` / `update` / `delete` / `rename` | ⚠️ Newer way to change refs (recent versions) |
| `git symbolic-ref HEAD refs/heads/<name>` | ⚠️ Point `HEAD` at a branch |
| `git checkout-index -a` | Copy files from the index to disk |
| `git merge-index` / `git merge-one-file` | Merge index entries with a helper program |
| `git pack-objects` | Create a pack |
| `git index-pack <pack>` | Create a pack's index |
| `git unpack-objects < <pack>` | Extract loose objects from a pack |
| `git fast-export --all` | Export history as a text stream |
| `git fast-import` | Import such a stream |

**Script helpers**

| Command | Description |
|---|---|
| `git check-ref-format --branch <name>` | Test whether a branch name is valid |
| `git check-mailmap "<Name> <email>"` | Look up a contact in `.mailmap` |
| `git column --mode=column` | Arrange stdin in columns |
| `git stripspace` | Remove extra whitespace |
| `git fmt-merge-msg` | Write a merge message |
| `git for-each-repo --config=<key> <command>` | Run a command in each configured repository |
| `git sh-setup` / `git sh-i18n` | Shared code for Git's own shell scripts |

```bash
# Make a commit by hand
echo "hello" > hello.txt
git update-index --add hello.txt
tree=$(git write-tree)
commit=$(git commit-tree "$tree" -p HEAD -m "Made with plumbing")
git update-ref HEAD "$commit"

# Ten most recently updated branches
git for-each-ref --sort=-committerdate --count=10 \
  --format='%(committerdate:short) %(refname:short) %(authorname)' refs/heads
```

---

## Server and Transport Commands

Git usually runs these for you.

| Command | Description |
|---|---|
| `git daemon --base-path=<dir> --export-all` | Serve repositories read-only over `git://` (no authentication) |
| `git http-backend` | Serve Git over HTTP through a web server |
| `git shell` | Restricted login shell for Git-only SSH users |
| `git instaweb` | Browse this repository in a local web page |
| `gitweb` | Web interface for repositories |
| `git update-server-info` | Prepare a repository for plain file hosting |
| `git upload-pack` | Server side of `fetch` |
| `git receive-pack` | Server side of `push` |
| `git upload-archive` | Server side of `archive --remote` |
| `git fetch-pack` / `git send-pack` | Client side of `fetch` / `push` |
| `git http-fetch` / `git http-push` | Older HTTP helpers |

```bash
# A simple private server over SSH
ssh user@server 'git init --bare /srv/git/project.git'
git remote add server user@server:/srv/git/project.git
git push -u server main
```

---

## Other Version Control Systems

These may need separate packages, such as `git-svn`.

| Command | Description |
|---|---|
| `git svn clone -s <url>` | Clone a Subversion repository with the standard layout |
| `git svn rebase` | Get new Subversion revisions |
| `git svn dcommit` | Send commits to Subversion |
| `git p4 clone <depot-path>` | Clone from Perforce |
| `git p4 sync` / `rebase` / `submit` | Update from, rebase on, or submit to Perforce |
| `git cvsimport` | Import from CVS |
| `git cvsexportcommit` | Export a commit to CVS |
| `git cvsserver` | Let CVS clients use a Git repository |
| `git archimport` | Import from GNU Arch |

---

## GUI Tools

| Command | Description |
|---|---|
| `gitk --all` | Browse history |
| `git gui` | Stage and commit in a window |
| `git gui blame <file>` | Visual blame |
| `git citool` | Make one commit in a window |

---

## Special Files and Refs

| Name | Purpose |
|---|---|
| `.gitignore` | Files to ignore |
| `.gitattributes` | How to treat files |
| `.gitmodules` | Submodule list |
| `.mailmap` | Combine several names or emails of one person |
| `.git-blame-ignore-revs` | Common name for a list of commits `blame` should skip |
| `.gitkeep` | Convention for keeping an empty folder; not special to Git |
| `.git/config` | Repository settings |
| `.git/hooks/` | Hook scripts |
| `.git/info/exclude` | Private ignore rules |
| `HEAD` | Current commit or branch |
| `ORIG_HEAD` | `HEAD` before a merge, rebase or reset |
| `FETCH_HEAD` | What was last fetched |
| `MERGE_HEAD` | The commit being merged |
| `CHERRY_PICK_HEAD` / `REVERT_HEAD` / `REBASE_HEAD` | The commit being processed |
| `refs/heads/*` | Local branches |
| `refs/remotes/*` | Remote-tracking branches |
| `refs/tags/*` | Tags |
| `refs/stash` | Latest stash |
| `refs/notes/*` | Notes |

---

## Workflows

| Workflow | How it works | Suits |
|---|---|---|
| GitHub Flow | Short branches from `main`, merged by pull request | Most teams and web apps |
| Trunk-based | Very small, frequent merges to `main`, often with feature flags | Strong CI/CD |
| Git Flow | `main`, `develop`, `feature/*`, `release/*`, `hotfix/*` | Scheduled, versioned releases |
| Forking | Everyone works in their own fork | Open source |

**GitHub Flow**

![GitHub Flow steps](images/github-flow.svg)

**Git Flow**

Features branch from `develop`. Releases branch from `develop` and merge into both `main` and `develop`. Hotfixes branch from `main` and also merge into both.

![Git Flow with main, develop, feature, release and hotfix branches](images/git-flow.svg)

**Trunk-based**

![Trunk-based development with short-lived branches](images/trunk-based.svg)

**Forking**

![Forking workflow between upstream, origin and your branch](images/forking-workflow.svg)

```bash
# Contribute to someone else's project
git clone git@github.com:you/project.git
cd project
git remote add upstream https://github.com/original/project.git
git switch -c fix/typo
# ...edit...
git commit -am "Fix typo in docs"
git push -u origin fix/typo
# Open a pull request on GitHub

# Later, update your fork
git fetch upstream
git switch main
git merge --ff-only upstream/main
git push origin main
```

---

## Oops, How Do I Fix This

**Committed to the wrong branch**

```bash
git branch feature/new          # keep the commit on a new branch
git reset --keep HEAD~1         # take it off the current one
git switch feature/new
```

**Wrong message on the last commit (not pushed)**

```bash
git commit --amend -m "Correct message"
```

**Pushed something bad to a shared branch**

```bash
git revert <commit>
git push
```

**Committed a large file or secret, not pushed yet**

```bash
git rm --cached big-file.zip
git commit --amend --no-edit
```

**Commits made in detached HEAD**

```bash
git switch -c save-my-work
```

**Push rejected (non-fast-forward)**

```bash
git pull --rebase
git push
```

**Throw away everything local and match the remote** ⚠️

```bash
git fetch origin
git reset --hard origin/main
git clean -nd     # preview, then use: git clean -fd
```

**Restore a deleted file**

```bash
git log --oneline --diff-filter=D -- path/to/file            # find the commit that deleted it
git restore --source=<that-commit>~1 -- path/to/file         # take it from just before
```

**Wrong author on the last commit (not pushed)**

```bash
git commit --amend --reset-author --no-edit
```

**A merge or rebase went wrong**

```bash
git merge --abort      # or: git rebase --abort
```

**"Detected dubious ownership"** (only if you trust the folder)

```bash
git config --global --add safe.directory /path/to/repo
```

**"Refusing to merge unrelated histories"**

```bash
git pull origin main --allow-unrelated-histories --no-rebase
```

---

## Useful Aliases

```bash
git config --global alias.st "status -sb"
git config --global alias.sw "switch"
git config --global alias.br "branch --sort=-committerdate"
git config --global alias.cm "commit -m"
git config --global alias.amend "commit --amend --no-edit"
git config --global alias.unstage "restore --staged"
git config --global alias.last "log -1 HEAD --stat"
git config --global alias.lg "log --graph --oneline --decorate --all"
git config --global alias.undo "reset --soft HEAD~1"
git config --global alias.pushf "push --force-with-lease"
git config --global alias.aliases "config --get-regexp ^alias\."

# A leading ! runs a shell command
git config --global alias.root '!git rev-parse --show-toplevel'
```

```bash
git st
git lg -20
```

---

## Deprecated Commands

You may see these in older guides.

| Command | Use instead |
|---|---|
| `git whatchanged` | `git log --raw --no-merges` |
| `git filter-branch` | `git filter-repo` (separate tool) |
| `git pack-redundant` | `git gc` or `git repack` |
| `git stash save` | `git stash push` |
| `git init-db` | `git init` |
| `git fsck-objects` | `git fsck` |

`git checkout` is **not** deprecated. `git switch` and `git restore` just split its two jobs into clearer commands.

---

## Learn More

- [Official reference](https://git-scm.com/docs)
- [Pro Git, a free book](https://git-scm.com/book)
- [Learn Git Branching, an interactive tutorial](https://learngitbranching.js.org)
- [GitHub Docs: Get started with Git](https://docs.github.com/en/get-started)

Found a mistake or something missing? Issues and pull requests are welcome.

To check your changes, run the same tests as GitHub Actions. They use temporary repositories and never touch your own.

```bash
python3 tests/check_readme.py
bash tests/test_commands.sh
```

## License

© 2026 Omar Emam. Licensed under [Creative Commons Attribution 4.0 International](LICENSE) (CC BY 4.0). You may share and adapt this guide, including commercially, as long as you give credit, link to the license and say if you made changes.
