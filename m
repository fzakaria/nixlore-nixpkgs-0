From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] glitchtip: 6.1.8 -> 6.2.0
Date: Wed, 01 Jul 2026 22:22:30 +0000
Message-ID: <537581.c4860505063@nixpkgs.nixlore.dev>
In-Reply-To: <537581@nixpkgs.nixlore.dev>
References: <537581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537581#issuecomment-4860505063
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fd75f0e`](https://github.com/Defelo/nixpkgs-review-gha/commit/fd75f0e6d24d9e26e2a7b8b85392e22385d46fab))

Command: `nixpkgs-review pr 537581 -a glitchtip.tests`
Commit: [`f504dba82a8015b86bbc5c90ae9f333ea23d72a9`](https://github.com/NixOS/nixpkgs/commit/f504dba82a8015b86bbc5c90ae9f333ea23d72a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f504dba82a8015b86bbc5c90ae9f333ea23d72a9..pull/537581/head))
Merge: [`7aedd302ee76a85a48cea0166160bf9a1cfc4718`](https://github.com/NixOS/nixpkgs/commit/7aedd302ee76a85a48cea0166160bf9a1cfc4718)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28551489847/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- glitchtip
- glitchtip.tests.glitchtip

---
### `aarch64-linux`
:x: 1 package failed to build:

- glitchtip
:grey_question: 1 package not supported on this runner:

- glitchtip.tests.glitchtip
