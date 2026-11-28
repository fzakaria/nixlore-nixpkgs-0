From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-go: strip llvm sections to satisfy newer go linker
Date: Sat, 28 Nov 2026 12:19:29 +0000
Message-ID: <594545.c7239147858@nixpkgs.nixlore.dev>
In-Reply-To: <594545@nixpkgs.nixlore.dev>
References: <594545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594545#issuecomment-7239147858
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594545`
Commit: [`6488fda546a99bce00ac02aed9ee91c3e4bb9f75`](https://github.com/NixOS/nixpkgs/commit/6488fda546a99bce00ac02aed9ee91c3e4bb9f75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6488fda546a99bce00ac02aed9ee91c3e4bb9f75..pull/594545/head))
Merge: [`5b9a7f29d83be3b9da815508bf2a08454b8e16de`](https://github.com/NixOS/nixpkgs/commit/5b9a7f29d83be3b9da815508bf2a08454b8e16de)

Triggered by @autrimpo (5968483)
Logs: https://github.com/autrimpo/nixpkgs-review-gha/actions/runs/46142385720/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- anytype-cli
:white_check_mark: 3 packages built:

- tantivy-go
- anytype-heart
- anytype

---
### `aarch64-linux`
:x: 1 package failed to build:

- anytype-cli
:white_check_mark: 3 packages built:

- tantivy-go
- anytype-heart
- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- anytype-cli
- tantivy-go
