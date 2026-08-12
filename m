From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence2: 2.27.3 -> 2.31.2
Date: Wed, 12 Aug 2026 00:02:34 +0000
Message-ID: <546282.c5260296842@nixpkgs.nixlore.dev>
In-Reply-To: <546282@nixpkgs.nixlore.dev>
References: <546282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546282#issuecomment-5260296842
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin:
```
         > # github.com/winfsp/cgofuse/fuse
         > vendor/github.com/winfsp/cgofuse/fuse/host_cgo.go:119:10: fatal error: 'fuse.h' file not found
         >   119 | #include <fuse.h>
         >       |          ^~~~~~~~
         > 1 error generated.
```
