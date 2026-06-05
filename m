From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-webui: 0.9.5 -> 0.9.6
Date: Fri, 05 Jun 2026 10:35:55 +0000
Message-ID: <528342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528342
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Diff: https://github.com/open-webui/open-webui/compare/v0.9.5...v0.9.6
Changelog: https://github.com/open-webui/open-webui/blob/v0.9.6/CHANGELOG.md

Refreshed:
- src hash
- frontend npmDepsHash

- Built on platform(s)
  - [x] x86_64-linux (`nix-build -A open-webui` lands `/nix/store/.../open-webui-0.9.6`; pythonImportsCheckPhase green)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528342
base-commit: 345a6a307471c3ae2d8320e69206348720f4d855
