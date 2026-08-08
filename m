From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.12.0 -> 2.13.0
Date: Sat, 08 Aug 2026 11:18:54 +0000
Message-ID: <550209.c5225868476@nixpkgs.nixlore.dev>
In-Reply-To: <550209@nixpkgs.nixlore.dev>
References: <550209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550209#issuecomment-5225868476
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 550209 -a pocket-id.tests`
Commit: [`291432fcd417beb37428265a8e4219ba82f36157`](https://github.com/NixOS/nixpkgs/commit/291432fcd417beb37428265a8e4219ba82f36157) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/291432fcd417beb37428265a8e4219ba82f36157..pull/550209/head))
Merge: [`bd57585cab95059048c82d299cb5296bdf368433`](https://github.com/NixOS/nixpkgs/commit/bd57585cab95059048c82d299cb5296bdf368433)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/31252926413/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- pocket-id
- pocket-id.tests.pocket-id
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- pocket-id
- pocket-id.tests.pocket-id
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- pocket-id
- pocket-id.tests.pocket-id

  :white_check_mark: 1 package built:

- tests.config-nix-unit
