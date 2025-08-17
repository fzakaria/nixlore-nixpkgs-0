From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: add dev output to fix static build
Date: Sun, 17 Aug 2025 11:07:59 +0000
Message-ID: <433640.c3194312900@nixpkgs.nixlore.dev>
In-Reply-To: <433640@nixpkgs.nixlore.dev>
References: <433640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433640#issuecomment-3194312900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433640 --package bubblewrap --package pkgsStatic.bubblewrap`
Commit: `093110250434ab159312cf6b19d2edb0e720df1c`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- bubblewrap
- bubblewrap.dev (bubblewrap.dev.dev)
- pkgsStatic.bubblewrap
- pkgsStatic.bubblewrap.dev (pkgsStatic.bubblewrap.dev.dev)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- bubblewrap
- bubblewrap.dev (bubblewrap.dev.dev)
- pkgsStatic.bubblewrap
- pkgsStatic.bubblewrap.dev (pkgsStatic.bubblewrap.dev.dev)

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- bubblewrap
- bubblewrap.dev
- pkgsStatic.bubblewrap
- pkgsStatic.bubblewrap.dev

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- bubblewrap
- bubblewrap.dev
- pkgsStatic.bubblewrap
- pkgsStatic.bubblewrap.dev
