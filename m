From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terragrunt: 1.2.1 -> 1.2.2
Date: Tue, 24 Nov 2026 09:31:12 +0000
Message-ID: <592505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592505
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __terragrunt__ from 1.2.1 to 1.2.2.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A terragrunt` (passed `versionCheckPhase`).
  - [x] Verified binary with `./result/bin/terragrunt --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592505
base-commit: e6e258e5bb618b283cd93546fd179fd4e831d31d
