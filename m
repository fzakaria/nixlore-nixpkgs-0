From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-gtk2: drop
Date: Thu, 13 Aug 2026 12:07:15 +0000
Message-ID: <551957.c5280176045@nixpkgs.nixlore.dev>
In-Reply-To: <551957@nixpkgs.nixlore.dev>
References: <551957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551957#issuecomment-5280176045
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551957`
Commit: [`35ee04bef1a5cf9e2a8b0620a4c235220a8e178d`](https://github.com/NixOS/nixpkgs/commit/35ee04bef1a5cf9e2a8b0620a4c235220a8e178d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35ee04bef1a5cf9e2a8b0620a4c235220a8e178d..pull/551957/head))
Merge: [`d2c4fce6930c5ce14650994aa8a290db5e3ce879`](https://github.com/NixOS/nixpkgs/commit/d2c4fce6930c5ce14650994aa8a290db5e3ce879)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31698049020/attempts/1

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- onlykey-agent
- python313Packages.libagent
- python313Packages.trezor-agent
- python314Packages.libagent
- python314Packages.trezor-agent
- trezor-agent

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 12 packages built:

- passExtensions.pass-tomb
- pinentry-all
- pinentry-curses
- pinentry-emacs
- pinentry-gnome3
- pinentry-qt
- pinentry-tty
- python313Packages.pynentry
- python314Packages.pynentry
- redlist
- tomb
- tpm-fido

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- onlykey-agent
- python313Packages.libagent
- python313Packages.trezor-agent
- python314Packages.libagent
- python314Packages.trezor-agent
- trezor-agent

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 12 packages built:

- passExtensions.pass-tomb
- pinentry-all
- pinentry-curses
- pinentry-emacs
- pinentry-gnome3
- pinentry-qt
- pinentry-tty
- python313Packages.pynentry
- python314Packages.pynentry
- redlist
- tomb
- tpm-fido

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- onlykey-agent
- python313Packages.libagent
- python313Packages.trezor-agent
- python314Packages.libagent
- python314Packages.trezor-agent
- trezor-agent

  :white_check_mark: 7 packages built:

- pinentry-curses
- pinentry-emacs
- pinentry-tty
- python313Packages.pynentry
- python314Packages.pynentry
- redlist
- tpm-fido
