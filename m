From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awk-language-server: fix cross compilation
Date: Tue, 27 Oct 2026 10:10:57 +0000
Message-ID: <578516.c6439125449@nixpkgs.nixlore.dev>
In-Reply-To: <578516@nixpkgs.nixlore.dev>
References: <578516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578516#issuecomment-6439125449
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578516 --package pkgsCross.aarch64-multiplatform.awk-language-server`
Commit: `84f4bf74f63e04888a91f16eaa7ef25943c1db78`

---
### `x86_64-linux`

  ✅ 1 package built:

- pkgsCross.aarch64-multiplatform.awk-language-server

Build-only result: a separate earlier runtime audit of this same PR head found that the AArch64 launcher selected build-platform Node. The runtime follow-up remains separate and is not validated by this build report.
