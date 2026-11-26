From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: 2.4.0 -> 2.5.0
Date: Thu, 26 Nov 2026 14:23:09 +0000
Message-ID: <592776.c7194744653@nixpkgs.nixlore.dev>
In-Reply-To: <592776@nixpkgs.nixlore.dev>
References: <592776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592776#issuecomment-7194744653
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃ error: Cannot build '/nix/store/4i6bhnz55pihkwarw1r00f60fq4gil4m-fastcdr-2.5.0.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/86d4pgikmsz3w187lspgb78axh446qvm-fastcdr-2.5.0
┃          /nix/store/mq8lyh52jg7vd8y3l352mbw4ja0jbhkv-fastcdr-2.5.0-doc
┃ error: hash mismatch in fixed-output derivation '/nix/store/vh7yd28m0sjgavqhams18pysdddxzs79-source.drv':
┃          specified: sha256-N0p98WJ2vz7svhR30LLLsGPtouXmgLd8B6nJrIDcSGs=
┃             got:    sha256-pIDXeZNllda010T9/arRgvtM3ar9/pAYvhcN7YbD30g=
```
