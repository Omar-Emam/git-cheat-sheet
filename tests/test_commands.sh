#!/usr/bin/env bash
# Runs the cheat sheet's examples against throwaway repositories.
# Every test starts from a fresh repository, so tests do not depend on each other.
# Usage: bash tests/test_commands.sh
set -u

ROOT=$(mktemp -d)
trap 'rm -rf "$ROOT"' EXIT

# Never touch the user's real Git configuration.
export GIT_CONFIG_GLOBAL="$ROOT/gitconfig" GIT_CONFIG_NOSYSTEM=1
export GIT_EDITOR=true GIT_TERMINAL_PROMPT=0 GIT_PAGER=cat
git config --global user.name "Test User"
git config --global user.email "test@example.com"
git config --global init.defaultBranch main
git config --global protocol.file.allow always

pass=0; fail=0; skip=0

# Fresh repository: three commits on main (A, B, C), one on feature (F), and a remote.
setup() {
  local dir; dir=$(mktemp -d "$ROOT/XXXXXX")
  git init -q --bare "$dir/remote.git"
  git init -q "$dir/repo"
  cd "$dir/repo" || exit 1
  local n
  for n in A B C; do
    echo "$n" > "$n.txt"; git add .; git commit -qm "$n"
  done
  git switch -qc feature HEAD~1
  echo F > F.txt; git add .; git commit -qm "F"
  git switch -q main
  git remote add origin "$dir/remote.git"
  git push -q -u origin main 2>/dev/null
}

# Tests use "grep -c", not "grep -q": -q stops reading early, which can break a pipe.
# t "name" 'commands': passes if every command succeeds.
t() {
  local out status
  # Not "if out=$(...)": Bash ignores "set -e" inside an if condition.
  out=$( (setup; set -eo pipefail; eval "$2") 2>&1 ); status=$?
  if [ "$status" -eq 0 ]; then
    pass=$((pass + 1)); echo "ok    $1"
  else
    fail=$((fail + 1)); echo "FAIL  $1"; echo "$out" | tail -5 | sed 's/^/      /'
  fi
}

# t_if <git command> "name" 'commands': skipped when this Git lacks the command.
t_if() {
  if git "$1" -h 2>&1 | grep -q "is not a git command"; then
    skip=$((skip + 1)); echo "skip  $2 (needs a newer Git)"
  else
    t "$2" "$3"
  fi
}

# t_min <version> "name" 'commands': skipped when Git is older than <version>.
t_min() {
  local have; have=$(git version | awk '{print $3}')
  if [ "$(printf '%s\n%s\n' "$1" "$have" | sort -V | head -1)" = "$1" ]; then
    t "$2" "$3"
  else
    skip=$((skip + 1)); echo "skip  $2 (needs Git $1)"
  fi
}

# no <command>: succeeds only if the command fails ("set -e" does not act on "! command").
no() { if "$@"; then return 1; fi; }
subject() { git log -1 --format=%s "${1:-HEAD}"; }

git --version
echo

# --- Stage and commit ---
t "restore --staged unstages but keeps edits" '
  echo x >> A.txt; git add A.txt; git restore --staged A.txt
  git diff --cached --quiet; no git diff --quiet'
t "restore discards unstaged edits" 'echo x >> A.txt; git restore A.txt; git diff --quiet'
t "amend --no-edit adds a file to the last commit" '
  echo x > new.txt; git add new.txt; git commit -q --amend --no-edit
  test "$(subject)" = C; git show --name-only --format= | grep -cx new.txt'
t "commit --trailer adds a co-author" '
  git commit -q --allow-empty -m m --trailer "Co-authored-by: S <s@example.com>"
  git log -1 --format=%b | grep -c "Co-authored-by: S"'
t "rm --cached keeps the file on disk" '
  git rm -q --cached A.txt; test -f A.txt; test -z "$(git ls-files A.txt)"'
t "clean -n deletes nothing, clean -fd deletes" '
  mkdir d; touch d/u; git clean -nd; test -f d/u; git clean -qfd; test ! -e d'
t "check-ignore names the rule" 'echo "*.log" > .gitignore; git check-ignore -v a.log | grep -c "\*.log"'
t "add with an exclude pathspec" '
  mkdir s; touch s/k ok; git add -- . ":!s/"; test "$(git diff --cached --name-only)" = ok'

# --- Branches ---
t "rename a branch locally and remotely" '
  git switch -q feature; git push -q -u origin feature
  git branch -m feature new-name; git push -q -u origin new-name; git push -q origin --delete feature
  git ls-remote --exit-code origin new-name; no git ls-remote --exit-code origin feature'
t "delete merged branches one-liner" '
  git branch done; git branch --merged main --format="%(refname:short)" | grep -vx main | xargs -r git branch -d
  no git rev-parse -q --verify done; git rev-parse -q --verify feature'
t "detached HEAD commits can be saved on a branch" '
  git switch -q --detach HEAD~1; git commit -q --allow-empty -m X; git switch -qc save-my-work
  test "$(git branch --show-current)" = save-my-work'

# --- Merge and conflicts ---
t "merge creates a commit with two parents" 'git merge -q -m M feature; git rev-parse -q --verify HEAD^2'
t "merge --ff-only refuses diverged branches" 'no git merge --ff-only feature'
t "merge --squash makes a single-parent commit" '
  git merge -q --squash feature; git commit -qm S; no git rev-parse -q --verify HEAD^2; test -f F.txt'
t "conflict: list, take one side, continue" '
  git switch -qc other HEAD~1; echo other > C.txt; git add .; git commit -qm O; git switch -q main
  no git merge other
  test "$(git diff --name-only --diff-filter=U)" = C.txt
  git show :2:C.txt; git show :3:C.txt
  git restore --theirs C.txt; git add C.txt; git merge --continue; test "$(cat C.txt)" = other'
t_min 2.38 "merge-tree does not touch files" 'git merge-tree --write-tree main feature; git diff --quiet HEAD'

# --- Stash ---
t "stash -u and pop restore everything" '
  echo x >> A.txt; echo u > u.txt; git stash push -q -u -m WIP; test ! -e u.txt; git diff --quiet
  git stash pop -q; test -f u.txt; no git diff --quiet'
t_min 2.35 "stash -S takes only staged changes" '
  echo x >> A.txt; git add A.txt; echo y >> B.txt; git stash -q -S
  git diff --quiet -- A.txt; no git diff --quiet -- B.txt'
t_min 2.51 "stash export and import" '
  echo x >> A.txt; git stash -q; git stash export --to-ref refs/stashes/me; git stash clear
  git stash import refs/stashes/me; git stash list | grep -c "stash@{0}"'

# --- Remotes ---
t "update local main without switching to it" '
  git switch -q feature; git branch -f main main~1; git fetch -q origin main:main
  test "$(git rev-parse main)" = "$(git rev-parse origin/main)"'
t "force-with-lease refuses to overwrite new remote work" '
  git clone -q "$(git remote get-url origin)" ../peer
  git -C ../peer commit -q --allow-empty -m peer; git -C ../peer push -q
  git commit -q --amend -m rewritten; no git push --force-with-lease'
t "tag: create, push, describe, delete" '
  git tag -a v1.2.0 -m "Release 1.2.0"; git push -q origin v1.2.0
  test "$(git describe --tags --abbrev=0)" = v1.2.0
  git tag -d v1.2.0; git push -q origin --delete v1.2.0; no git ls-remote --exit-code origin v1.2.0'

# --- Undo ---
t "reset --soft keeps changes staged" 'git reset -q --soft HEAD~1; test "$(git diff --cached --name-only)" = C.txt'
t "reset (mixed) keeps files, clears the index" 'git reset -q HEAD~1; test -f C.txt; git diff --cached --quiet'
t "reset --hard removes the changes" 'git reset -q --hard HEAD~1; test ! -e C.txt'
t "revert undoes a commit with a new one" '
  git revert --no-edit HEAD; test ! -e C.txt; test "$(git rev-list --count HEAD)" = 4'
t "move a commit to the right branch" '
  git branch rescued; git reset -q --keep HEAD~1; git switch -q rescued; test "$(subject)" = C'
t "restore a deleted file from history" '
  git rm -q A.txt; git commit -qm del
  c=$(git log --format=%h --diff-filter=D -- A.txt); git restore --source="$c~1" -- A.txt; test -f A.txt'
t "reflog undoes a bad reset" 'git reset -q --hard HEAD~2; git reset -q --hard "HEAD@{1}"; test "$(subject)" = C'

# --- Rebase and cherry-pick ---
t "rebase puts feature on top of main" 'git switch -q feature; git rebase -q main; git merge-base --is-ancestor main HEAD'
t "fixup commit and autosquash" '
  echo x >> B.txt; git add .; git commit -q --fixup=HEAD~1; git rebase -q -i --autosquash HEAD~2~1
  test "$(git rev-list --count HEAD)" = 3; git show --format= HEAD~1 | grep -c "+x"'
t "rebase --onto moves only the feature commits" '
  git switch -qc develop main~1; git commit -q --allow-empty -m D
  git switch -qc topic; echo T > T.txt; git add .; git commit -qm T
  git rebase -q --onto main develop topic; test "$(git log --format=%s main..topic)" = T'
t "cherry-pick -x records the source" '
  git cherry-pick -x feature; git log -1 --format=%b | grep -c "cherry picked from commit"'

# --- Inspect ---
t "log filters" '
  test "$(git log --format=%s -S C -- C.txt)" = C; git log -L 1,1:A.txt; test "$(git log --oneline main..feature | wc -l)" -eq 1'
t "grep and blame" 'git grep -n A -- "*.txt"; git blame -L 1,1 A.txt'
t "bisect run finds the first bad commit" '
  git bisect start HEAD HEAD~2; git bisect run sh -c "! test -f B.txt"
  test "$(subject refs/bisect/bad)" = B; git bisect reset'

# --- Advanced ---
t "worktree add and remove" 'git worktree add -b hotfix ../hf main; test -f ../hf/A.txt; git worktree remove ../hf'
t "submodule add and remove" '
  git submodule add "$(git remote get-url origin)" libs/lib; git commit -qm add
  git submodule deinit -f libs/lib; git rm -qf libs/lib; rm -rf .git/modules/libs/lib; git commit -qm rm'
t "sparse-checkout keeps only one folder" '
  mkdir a b; touch a/1 b/1; git add .; git commit -qm dirs
  git sparse-checkout set a; test -e a/1; test ! -e b/1; git sparse-checkout disable; test -e b/1'
t "format-patch and am" '
  git format-patch -1 feature --stdout > ../p.patch; git am ../p.patch; test "$(subject)" = F'
t "bundle backup and restore" 'git bundle create ../b.bundle --all; git clone -q ../b.bundle ../r; test -f ../r/A.txt'
t "archive with a prefix" 'git archive --prefix=app/ HEAD | tar -t | grep -cx app/A.txt'
t "notes" 'git notes add -m hi HEAD; test "$(git notes show HEAD)" = hi'
t "commit by hand with plumbing" '
  echo hello > hello.txt; git update-index --add hello.txt; tree=$(git write-tree)
  c=$(git commit-tree "$tree" -p HEAD -m Plumbing); git update-ref HEAD "$c"; test "$(subject)" = Plumbing'
t "largest files one-liner" '
  git rev-list --objects --all |
    git cat-file --batch-check="%(objecttype) %(objectname) %(objectsize) %(rest)" |
    awk "\$1 == \"blob\"" | sort -k3 -n -r | grep -c A.txt'
t "maintenance" 'git gc -q; git fsck; git commit-graph write --reachable; git commit-graph verify; git maintenance run'

# --- Newer commands: skipped on older versions of Git ---
t_if refs "refs verify" 'git refs verify'
t_if repo "repo info and structure" 'git repo info --all; git repo structure'
t_if last-modified "last-modified" 'git last-modified -- A.txt | grep -c A.txt'
t_if url-parse "url-parse" 'test "$(git url-parse -c host https://example.com/user/repo)" = example.com'
t_if replay "replay runs" 'git replay --onto main main..feature'
t_if history "history reword" 'GIT_EDITOR="sed -i.bak 1s/.*/Better/" git history reword HEAD~1; test "$(subject HEAD~1)" = Better'
t_min 2.55 "history fixup" '
  echo x >> B.txt; git add B.txt; git history fixup HEAD~1; git show --format= HEAD~1 | grep -c "+x"'
if git history -h 2>&1 | grep -q "history drop"; then
  t "history drop" 'git history drop HEAD~1; test ! -e B.txt || test "$(git ls-files B.txt)" = ""; test "$(git rev-list --count HEAD)" = 2'
fi
if git history -h 2>&1 | grep -q "history squash"; then
  t "history squash" 'git history squash --no-edit --update-refs=head HEAD~2..HEAD; test "$(git rev-list --count HEAD)" = 2'
fi

echo
echo "$pass passed, $fail failed, $skip skipped"
[ "$fail" -eq 0 ]
