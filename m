From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ansible-language-server: 26.6.0 -> 26.11.0
Date: Mon, 23 Nov 2026 09:12:36 +0000
Message-ID: <592036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592036
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __ansible-language-server__ from 26.6.0 to 26.11.0.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A ansible-language-server`.
  - [x] Verified binary startup with `./result/bin/ansible-language-server --stdio`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592036
base-commit: e63568df4d4ca1aa8d2c87b04b6aa689b628a56f
