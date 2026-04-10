From: "halfwhey" <halfwhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] obsidian-headless: init at 0.0.9
Date: Fri, 10 Apr 2026 01:15:02 +0000
Message-ID: <508487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487
X-GitHub-Login: halfwhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds obsidian-headless, a headless CLI client for Obsidian Sync and Obsidian Publish. 

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508487
base-commit: cc616831d4e36224c34a04fee5bfacc4ed5fdcd3
