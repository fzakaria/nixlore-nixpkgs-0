From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weaviate-client: relax grpcio bound to fix build
Date: Sat, 09 May 2026 17:03:38 +0000
Message-ID: <518439.c4413066765@nixpkgs.nixlore.dev>
In-Reply-To: <518439@nixpkgs.nixlore.dev>
References: <518439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518439#issuecomment-4413066765
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518439`
Commit: [`813c0e9ad8009603640559e4c54f15959551e921`](https://github.com/NixOS/nixpkgs/commit/813c0e9ad8009603640559e4c54f15959551e921) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/813c0e9ad8009603640559e4c54f15959551e921..pull/518439/head))
Merge: [`b009a52ab692f535f46f953643ddd24e7e112cf9`](https://github.com/NixOS/nixpkgs/commit/b009a52ab692f535f46f953643ddd24e7e112cf9)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25606562849

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.weaviate-client
- python313Packages.weaviate-client.dist
- python314Packages.weaviate-client
- python314Packages.weaviate-client.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
