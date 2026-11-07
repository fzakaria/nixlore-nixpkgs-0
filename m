From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sdk-crypto-nodejs: fix build with system libs
Date: Sat, 07 Nov 2026 18:35:16 +0000
Message-ID: <584291.c6711413383@nixpkgs.nixlore.dev>
In-Reply-To: <584291@nixpkgs.nixlore.dev>
References: <584291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584291#issuecomment-6711413383
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 584291`
Commit: [`bc978bc15a8c479ee39dbddd8eeb58dadf99d6dd`](https://github.com/NixOS/nixpkgs/commit/bc978bc15a8c479ee39dbddd8eeb58dadf99d6dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc978bc15a8c479ee39dbddd8eeb58dadf99d6dd..pull/584291/head))
Merge: [`fbaab03ff3793d5164e29e2d6af97501a6aaff3b`](https://github.com/NixOS/nixpkgs/commit/fbaab03ff3793d5164e29e2d6af97501a6aaff3b)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/42400563952/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- matrix-hookshot
:white_check_mark: 4 packages built:

- matrix-sdk-crypto-nodejs
- mjolnir
- matrix-appservice-irc
- draupnir

---
### `aarch64-linux`
:x: 1 package failed to build:

- matrix-hookshot
:white_check_mark: 4 packages built:

- matrix-appservice-irc
- matrix-sdk-crypto-nodejs
- mjolnir
- draupnir

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- matrix-hookshot
:white_check_mark: 3 packages built:

- draupnir
- matrix-sdk-crypto-nodejs
- mjolnir
