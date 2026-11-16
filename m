From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino-cli: 1.5.1 -> 1.6.0
Date: Mon, 16 Nov 2026 16:20:23 +0000
Message-ID: <589081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589081
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __arduino-cli__ from 1.5.1 to 1.6.0.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A arduino-cli`.
  - [x] Verified binary with `./result/bin/arduino-cli` and `./result/bin/arduino-cli version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589081
base-commit: 09f5fab8affec328c555d933aa0a66d8d4cb1ba4
