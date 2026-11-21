From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] argc: 1.24.0 -> 1.25.0
Date: Sat, 21 Nov 2026 10:19:31 +0000
Message-ID: <591231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591231
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __argc__ from 1.24.0 to 1.25.0.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A argc`.
  - [x] Verified binary with `./result/bin/argc --argc-version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591231
base-commit: 7f8ff48ae3cc7af665c876e9253b25f9dc91a999
