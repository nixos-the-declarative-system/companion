# companion, version 26.11: the book's /etc/nixos, born in NixOS 26.11

You are on the **26.11 version** of this repository. The book *NixOS: The
Declarative System* was written and checked on NixOS 26.05, and the `main`
branch is its `/etc/nixos`, commit after commit. This branch is the same
repository for a machine **born in 26.11**: each commit is the book's, with
what ["The 26.11 update to the book"](https://github.com/nixos-the-declarative-system/book/blob/main/update-26.11.md) changes in 26.11, and the same message
(with one exception, Appendix F, which the update has you commit
differently).

It serves the same purposes as `main`:

- **comparing** your repository with ours, at any point in the book;
- **recovering** a file that went astray along the way.

It is not meant to be deployed as is: its keys, its vaults and its hardware
observations are those of our machines, not yours (see "What differs on your
side").

**Was your machine born in 26.05?** This branch is not for you: its
`stateVersion`s are those of a birth in 26.11, and are not to be copied. Read
the guide ["Upgrading your repository to 26.11"](https://github.com/nixos-the-declarative-system/book/blob/main/upgrading-to-26.11.md).

## The checkpoints

One tag per chapter marks its last commit, prefixed with the version:
`26.11/13-structuring`, `26.11/14-services`, and so on up to
`26.11/32-contributing`, plus `26.11/end-of-story`. "Channels and Their
Limits" commits nothing: there is no `26.11/18-` tag.

```console
$ git log --oneline 26.11/20-packaging..26.11/21-overlays    # a chapter's commits
$ git diff 26.11/20-packaging 26.11/21-overlays               # everything it changed
$ git show 26.11/22-secrets:modules/users.nix                 # a file, as it stood then
$ git diff 21-overlays 26.11/21-overlays                      # what 26.11 changes there
```

The last line compares a point in the book with its 26.11 counterpart: it
shows you, file by file, what the update describes.

## The branches

- `nixos-26.11`: the story, from "Structuring Your Configuration" to
  "Contributing to nixpkgs";
- `nixos-26.11-runner`: Appendix F, "The Forge Runner", on the
  `services.forgejo-runner` module (tag `26.11/F-runner`);
- `nixos-26.11-real-machine`: Appendix G, "The Workstation on Real Hardware"
  (tag `26.11/G-workstation`).

Both appendices start from `26.11/end-of-story` and ignore each other.

## Before git

Chapters 4 to 12 come before the first commit. Their states and their
command sheets live in the `nixos-26.11` branch of the
[snippets](https://github.com/nixos-the-declarative-system/snippets/tree/nixos-26.11)
repository.

## What changes in 26.11

"The 26.11 update to the book" lists it by page; in the files, it comes down
to this:

- the `stateVersion`s (system and Home Manager) at `"26.11"`, and the
  `nixos-26.11` and `release-26.11` branches in `flake.nix`;
- `cacert` among the build tools of `packages/my-blog.nix` (chapter
  "Packaging");
- in `overlays/tweaks.nix`, no htop tweak, and ripgrep moved forward to
  16.0.0 (chapter "Overlays and Overrides");
- a fourth exclusion, `~/.gvfs`, in the workstation's backup (chapter
  "Rebuilding from Scratch");
- on `nixos-26.11-runner`, jury's runner on `services.forgejo-runner`, and
  its two tokens in the vault.

Add to this one erratum of the book, which holds in 26.05 too: in
`tests/web-network-access.nix`, from the chapter "Testing Your
Configuration" on, the witness waits for its address before knocking (E7
in the [errata](https://github.com/nixos-the-declarative-system/book/blob/main/errata.md)).

## What differs on your side

Your repository will never be identical to ours, and that is as it should be.
Expect these differences, and only these:

- **commit hashes and dates**: they belong to your own history;
- **identities**: the age keys in `.sops.yaml`, the SSH keys (`authorizedKeys`,
  `knownHosts`), the `workshop-1:…` signing key in `remote-access.nix`, and,
  on `nixos-26.11-runner`, the UUIDs of the two runners. This repository
  carries the ones the book and the update print; where the page abridges one
  (`AAAAIB7fq…`), it keeps the printed beginning. Every machine, every person
  and every runner draws their own at random: yours will be different;
- **the vaults** `secrets/*.yaml`: encrypted for the book's keys, so unreadable
  to you, and they hold nothing but placeholders in place of the values. They
  show their shape (the names of the secrets, the recipients); yours are
  encrypted for your keys;
- **the hardware observations** (`hardware-configuration.nix`): those of our
  machines; on the `nixos-26.11-real-machine` branch, those of a real machine,
  which is not yours;
- **`certificates/`**: our house's authority; yours will be your own;
- **the lock** `flake.lock`: it pins nixpkgs to commit `c8885d2`, the one of
  the 26.11 ISO on which the book was replayed. The input follows the
  `nixos-26.11` branch; `flake.nix` carries that commit as a comment, for
  whoever wants our versions byte for byte. Never paste the pin the book
  prints, `b3fe958`: it is a snapshot of 26.05;
- **the `site` input** of the flake points to `https://forge/camille/carnet.git`,
  your private forge (chapter "The Private Forge"): it only resolves on your
  side. The original notebook is
  [here](https://github.com/nixos-the-declarative-system/carnet);
- **the addresses** `192.168.122.x`: those of our hypervisor; the book teaches
  you to find yours.

One step in the book is conditional and does not enter this history: "the
address book corrects itself" (chapter "Birth of the Server"), if your
showcase's address differs from ours.

A few lines, finally, are neither in the book, nor in the update, nor in
the errata: the
commented pin in `flake.nix`, the reminder, above `trusted-public-keys`, that
the signing key is the one of *your* workshop, and, on `nixos-26.11-runner`,
the same reminder above each runner's UUID. This `README.md` and the
`LICENSE` are the only other intruders.

## Found a typo?

Open an *issue* on this repository: your report will help the readers who
come after you.

## License

[CC0 1.0](LICENSE): copy, adapt, no strings attached.

---

**This project is independent.** It is neither affiliated with nor endorsed by
the NixOS Foundation or the NixOS community project; "NixOS" is used here only
to name the operating system the book is about. Official site of the community
project: [nixos.org](https://nixos.org).
