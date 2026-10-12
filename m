From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-connect-go: 1.21.0 -> 2.0.0
Date: Mon, 12 Oct 2026 10:32:23 +0000
Message-ID: <572060.c6122484786@nixpkgs.nixlore.dev>
In-Reply-To: <572060@nixpkgs.nixlore.dev>
References: <572060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572060#issuecomment-6122484786
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 572060`
Commit: [`1e02eec5c8514a62a405a0522829bd839e1da913`](https://github.com/NixOS/nixpkgs/commit/1e02eec5c8514a62a405a0522829bd839e1da913) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e02eec5c8514a62a405a0522829bd839e1da913..pull/572060/head))
Merge: [`a75e09e929f9f81880c3a4cc4fbadc6b44650f87`](https://github.com/NixOS/nixpkgs/commit/a75e09e929f9f81880c3a4cc4fbadc6b44650f87)

Triggered by @06kellyjac (9866621)
Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/38236245201/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- connect-go-v2-migrate
- nixpkgs-manual
- protoc-gen-connect-go_1
- protoc-gen-connect-go

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- connect-go-v2-migrate
- nixpkgs-manual
- protoc-gen-connect-go_1
- protoc-gen-connect-go

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- protoc-gen-connect-go
- protoc-gen-connect-go_1
:white_check_mark: 2 packages built:

- connect-go-v2-migrate
- nixpkgs-manual
