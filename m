From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trailbase: fix build due to system libraries
Date: Tue, 10 Nov 2026 08:49:49 +0000
Message-ID: <585320.c6763081577@nixpkgs.nixlore.dev>
In-Reply-To: <585320@nixpkgs.nixlore.dev>
References: <585320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585320#issuecomment-6763081577
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 585320`
Commit: [`371cda8f50360e891751a8f52fd275ffc607dc26`](https://github.com/NixOS/nixpkgs/commit/371cda8f50360e891751a8f52fd275ffc607dc26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/371cda8f50360e891751a8f52fd275ffc607dc26..pull/585320/head))
Merge: [`8313896cd2a3a8bd20d6ba8d9efe3f51d6a2e9e7`](https://github.com/NixOS/nixpkgs/commit/8313896cd2a3a8bd20d6ba8d9efe3f51d6a2e9e7)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/42781372963/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.trailbase
- python314Packages.trailbase
- trailbase

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.trailbase
- python314Packages.trailbase

  :white_check_mark: 1 package built:

- trailbase
