From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.helpdev: migrate to pyproject
Date: Thu, 23 Jul 2026 14:45:18 +0000
Message-ID: <544361.c5059805867@nixpkgs.nixlore.dev>
In-Reply-To: <544361@nixpkgs.nixlore.dev>
References: <544361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544361#issuecomment-5059805867
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 544361`
Commit: [`8cae7a3d3afe7ad54c44f9f54d7dd12f8fcc35e0`](https://github.com/NixOS/nixpkgs/commit/8cae7a3d3afe7ad54c44f9f54d7dd12f8fcc35e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cae7a3d3afe7ad54c44f9f54d7dd12f8fcc35e0..pull/544361/head))
Merge: [`b9e2610d32738c6e63acc708796546059d61a019`](https://github.com/NixOS/nixpkgs/commit/b9e2610d32738c6e63acc708796546059d61a019)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30015729998/attempts/1

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- electron-cash
- electrum-grs
- electrum-ltc

  :x: 5 packages failed to build:

- python313Packages.spyder
- python313Packages.stytra
- python314Packages.spyder
- python314Packages.stytra
- spyder

  :white_check_mark: 7 packages built:

- blockstream-electrs
- electrum
- python313Packages.helpdev
- python313Packages.qdarkstyle
- python314Packages.helpdev
- python314Packages.qdarkstyle
- smb3-foundry

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- electron-cash
- electrum-grs
- electrum-ltc

  :x: 5 packages failed to build:

- python313Packages.spyder
- python313Packages.stytra
- python314Packages.spyder
- python314Packages.stytra
- spyder

  :white_check_mark: 6 packages built:

- electrum
- python313Packages.helpdev
- python313Packages.qdarkstyle
- python314Packages.helpdev
- python314Packages.qdarkstyle
- smb3-foundry

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 3 packages marked as broken and skipped:

- electron-cash
- electrum-grs
- electrum-ltc

  :x: 3 packages failed to build:

- electrum
- python313Packages.stytra
- python314Packages.stytra

  :white_check_mark: 5 packages built:

- python313Packages.helpdev
- python313Packages.qdarkstyle
- python314Packages.helpdev
- python314Packages.qdarkstyle
- smb3-foundry
