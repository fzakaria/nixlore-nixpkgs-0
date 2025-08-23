From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.cupy: Build is broken with `error: cython-0.29.37.1 not supported for interpreter python3.13`
Date: Sat, 23 Aug 2025 00:27:46 +0000
Message-ID: <436026.c3216005544@nixpkgs.nixlore.dev>
In-Reply-To: <436026@nixpkgs.nixlore.dev>
References: <436026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436026#issuecomment-3216005544
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found https://github.com/NixOS/nixpkgs/pull/419894/files, which looks like it solved the problem for another package. I might test if that works here too.
