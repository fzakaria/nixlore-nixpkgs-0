From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Sun, 15 Mar 2026 06:57:52 +0000
Message-ID: <499759.c4062419735@nixpkgs.nixlore.dev>
In-Reply-To: <499759@nixpkgs.nixlore.dev>
References: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759#issuecomment-4062419735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally speaking, I agree with this, but I think sometimes it's not a bad idea to be a bit opinionated.  In this case, `zstd` is the superior algorithm.
