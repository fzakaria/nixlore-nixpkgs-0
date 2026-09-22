From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 02:44:22 +0000
Message-ID: <565635.c5770478736@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-5770478736
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565635 --additional-package pkgsCross.aarch64-multiplatform.goverview --additional-package pkgsCross.aarch64-multiplatform.treefmt`
Commit: `3c462bf0e85abbbe03ae1f4dc635b46017f28d73`

---
### `x86_64-linux`

  ✅ 3 packages built:

- pkgsCross.aarch64-multiplatform.goverview
- pkgsCross.aarch64-multiplatform.treefmt
- winboat

(treefmt chosen as a random CGo-enabled package)
