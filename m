From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mucommander: unbreak on darwin
Date: Fri, 04 Dec 2026 05:33:26 +0000
Message-ID: <597343.c7402502570@nixpkgs.nixlore.dev>
In-Reply-To: <597343@nixpkgs.nixlore.dev>
References: <597343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597343#issuecomment-7402502570
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597343 --build-args='--show-trace --verbose'`
Commit: [`9dad9b3f20a3ac902cd8c3d9a9cb4b9e2df9e810`](https://github.com/NixOS/nixpkgs/commit/9dad9b3f20a3ac902cd8c3d9a9cb4b9e2df9e810) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dad9b3f20a3ac902cd8c3d9a9cb4b9e2df9e810..pull/597343/head))
Merge: [`815fbc469921460613b2bed1a50a6ec1af34ddbe`](https://github.com/NixOS/nixpkgs/commit/815fbc469921460613b2bed1a50a6ec1af34ddbe)

Triggered by @DaVinci42 (4347318)
Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/47274054406/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- mucommander
