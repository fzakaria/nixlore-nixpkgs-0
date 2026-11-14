From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: add larsartmann
Date: Sat, 14 Nov 2026 16:41:04 +0000
Message-ID: <588265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588265
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `larsartmann` to `maintainers/maintainer-list.nix`: Lars Artmann, git@lars.software, github `LarsArtmann`, githubId 23587853 (verified against the GitHub API). No keys attribute — none registered. Positioned between `larry0x` and `larsr` per the file's sorted order; the file parses (`nix-instantiate --parse`).

Filed as a draft per the automation/AI policy: the change was drafted with LLM assistance (disclosed via the `Assisted-by:` commit trailer) and awaits the accountable human review before being marked ready.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (draft pending review; `Assisted-by:` trailer on the commit).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (`nix-instantiate --parse maintainers/maintainer-list.nix` passes)

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588265
base-commit: b9fea825eba7db9b9ed29038b92236c51b1c95f3
