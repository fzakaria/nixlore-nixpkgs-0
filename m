From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ansible-doctor: 8.4.4 -> 8.4.5
Date: Wed, 25 Nov 2026 08:38:26 +0000
Message-ID: <592932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592932
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __ansible-doctor__ from 8.4.4 to 8.4.5.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A ansible-doctor`.
  - [x] Verified binary with `./result/bin/ansible-doctor --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592932
base-commit: 929c2e36567a2a5cbc10e3e0a7946c94a656b7b2
