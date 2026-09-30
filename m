From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Wed, 30 Sep 2026 12:42:33 +0000
Message-ID: <567511.rc4144672626@nixpkgs.nixlore.dev>
In-Reply-To: <567511.patch.9f608b0e0061@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev> <567511.patch.9f608b0e0061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#discussion_r4144672626
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md

```suggestion
{ lib, runCommand, phoronix-test-suite }:
```
