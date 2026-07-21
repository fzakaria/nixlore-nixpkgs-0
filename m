From: "Tarek-L" <Tarek-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] logo-ls-modernized: init at 1.3.7
Date: Tue, 21 Jul 2026 10:50:01 +0000
Message-ID: <544141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544141
X-GitHub-Login: Tarek-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Added `logo-ls-modernized`, a modern replacement for `ls` written in Go. It provides file listings with icons, colors, and git integration.

Homepage: https://github.com/orhnk/logo-ls-modernized

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin

- Tested, as applicable:
  - [x] Ran `nixpkgs-review wip` on this PR.
  - [x] Tested basic functionality of the binary in `./result/bin/`.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544141
base-commit: 3d2613bc58a1f5b7805467a63a825e1d7bc9b7a9
