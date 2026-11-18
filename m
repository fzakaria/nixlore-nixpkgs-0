From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ast-grep: 0.51.2 -> 0.51.3
Date: Wed, 18 Nov 2026 08:42:03 +0000
Message-ID: <589821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589821
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __ast-grep__ from 0.51.2 to 0.51.3.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Ran unit tests (`cargoCheckHook` passed).
  - [x] Built locally with `nix-build -A ast-grep`.
  - [x] Verified binary with `./result/bin/ast-grep --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589821
base-commit: afd03482fa4e2aa779c4e39315ec5fd4064a5d00
