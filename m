From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Fri, 13 Feb 2026 21:33:05 +0000
Message-ID: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Playwright CLI (playwright-cli) packaged from upstream release v0.1.0.

Tested:
- nix-build -A playwright-cli
- ./ci/nixpkgs-vet.sh master
- nix fmt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490230
base-commit: 6cf5e139ef501c26cb9c1d465919161f80a0d1cb
