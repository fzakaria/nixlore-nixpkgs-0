From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-ci-local: 4.76.1 -> 4.77.1
Date: Fri, 20 Nov 2026 09:05:25 +0000
Message-ID: <590774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590774
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update __gitlab-ci-local__ from 4.76.1 to 4.77.1.

- Update `node_modules` hash.

### Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Built locally with `nix-build -A gitlab-ci-local`.
  - [x] Verified binary with `./result/bin/gitlab-ci-local --version`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590774
base-commit: 88a489d714f1cec58b4c7e67c98d29435deec0c1
