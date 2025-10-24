From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiohttp: 3.13.0 -> 3.13.1
Date: Fri, 24 Oct 2025 07:04:13 +0000
Message-ID: <453680.c3441412486@nixpkgs.nixlore.dev>
In-Reply-To: <453680@nixpkgs.nixlore.dev>
References: <453680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453680#issuecomment-3441412486
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @mweinelt backports-zstd is broken
```
error: hash mismatch in fixed-output derivation '/nix/store/xfa579d8c2ch3vzglip985dn5nbsvmps-source.drv':
         specified: sha256-MRtj40vjCPtV9/RDgun/APzva4lv+TnXeBKD9RNlkII=
            got:    sha256-PNM/iaj4r2M1IYh6RDRVMm4gn/UMHqlxnI5Lh4DTRmQ=
```
