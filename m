From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] faust2: 2.81.10 -> 2.83.1, unpin LLVM
Date: Thu, 18 Dec 2025 11:51:47 +0000
Message-ID: <471911.c3669915957@nixpkgs.nixlore.dev>
In-Reply-To: <471911@nixpkgs.nixlore.dev>
References: <471911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471911#issuecomment-3669915957
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to build locally:
```
failed: hash mismatch in fixed-output derivation '/nix/store/f67bhw0j27nqv466r2czazjfqcdad5hc-source.drv
```
So the hash of faust is incorrect.
