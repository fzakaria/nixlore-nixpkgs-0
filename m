From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Thu, 27 Aug 2026 17:59:50 +0000
Message-ID: <555729.c5443153562@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5443153562
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ⚠️ Electron takes too long to build so I confirmed losslesscut builds fine on Linux with the cached version in a separate branch

https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33062563720

# ⚠️ The Darwin build failure is also present on latest unstable

https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33104512452/job/98630649835

## :x: `nixpkgs-review` result for [#555729](https://github.com/NixOS/nixpkgs/pull/555729)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p losslesscut`
Commit: [`d6b70ff65c3f2f51606bec61e0e6cbd62562ba49`](https://github.com/NixOS/nixpkgs/commit/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49..pull/555729/head))
Merge: [`ccdeb8e28589c77862e6cfd0b0be6de8032766e1`](https://github.com/NixOS/nixpkgs/commit/ccdeb8e28589c77862e6cfd0b0be6de8032766e1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33145197163/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- losslesscut
