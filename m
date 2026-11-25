From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] argocd: 3.6.2 -> 3.6.3
Date: Wed, 25 Nov 2026 08:50:16 +0000
Message-ID: <592934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592934
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __argocd__ from 3.6.2 to 3.6.3.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A argocd`.
  - [x] Verified binary with `./result/bin/argocd version --client`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592934
base-commit: 331a3cb7c6b35680456f9d9e7b9c3bb0c7b64431
