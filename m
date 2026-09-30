From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] angular-cli: init at 22.3.0, vernissage-server, vernissage-web: init at 1.45.2, vernissage-push: init at 1.1.1, nixos/vernissage: init, nixos/tests/vernissage: add vernissage test
Date: Wed, 30 Sep 2026 21:44:24 +0000
Message-ID: <568316.c5920261473@nixpkgs.nixlore.dev>
In-Reply-To: <568316@nixpkgs.nixlore.dev>
References: <568316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568316#issuecomment-5920261473
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568316`
Commit: [`1a62e1b817dc272431023bb591e9141181967519`](https://github.com/NixOS/nixpkgs/commit/1a62e1b817dc272431023bb591e9141181967519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a62e1b817dc272431023bb591e9141181967519..pull/568316/head))
Merge: [`2831919217b79dbffce72910d0acfcd622672fb4`](https://github.com/NixOS/nixpkgs/commit/2831919217b79dbffce72910d0acfcd622672fb4)

Triggered by @Cameo007 (80521473)
Logs: https://github.com/Cameo007/nixpkgs-review-gha/actions/runs/36778216467/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools
:white_check_mark: 4 packages built:

- angular-cli
- vernissage-push
- vernissage-server
- vernissage-web

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- tests.nixos-functions.nixos-test
- nixos-install-tools
:x: 1 package failed to build:

- vernissage-server
:white_check_mark: 3 packages built:

- angular-cli
- vernissage-push
- vernissage-web

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- angular-cli
- vernissage-push
- vernissage-server
- vernissage-web
