From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ttf_bitstream_vera: rename to ttf-bitstream-vera, set more `meta` attributes, modernize
Date: Tue, 29 Sep 2026 10:00:30 +0000
Message-ID: <568192.c5887951108@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192#issuecomment-5887951108
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To verify that xquartz builds on darwin:

## :white_check_mark: `nixpkgs-review` result for [#568192](https://github.com/NixOS/nixpkgs/pull/568192)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 568192`
Commit: [`0a2976b77f0a30567b93b7d457b1347deb4884a5`](https://github.com/NixOS/nixpkgs/commit/0a2976b77f0a30567b93b7d457b1347deb4884a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a2976b77f0a30567b93b7d457b1347deb4884a5..pull/568192/head))
Merge: [`a7c4be69b491e0ba4b7f13b90d9ea73cdff0a269`](https://github.com/NixOS/nixpkgs/commit/a7c4be69b491e0ba4b7f13b90d9ea73cdff0a269)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/36551130140/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- setbfree
- ttf-bitstream-vera

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ttf-bitstream-vera

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ttf-bitstream-vera
- xquartz
