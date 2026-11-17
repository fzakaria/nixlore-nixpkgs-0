From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] airgorah: 0.8.1 -> 0.9.0
Date: Tue, 17 Nov 2026 09:45:28 +0000
Message-ID: <589429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589429
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __airgorah__ from 0.8.1 to 0.9.0.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Ran unit tests (`cargoCheckHook` passed).
  - [x] Built locally with `nix-build -A airgorah`.
  - [x] Verified binaries with `./result/bin/airgorah --help` .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589429
base-commit: 5558eb8d9e23cf793554ce81227f966f99aab66d
