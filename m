From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: turn lua, lua5, luaPackages into aliases
Date: Sat, 03 Oct 2026 16:56:25 +0000
Message-ID: <569839.c5971315407@nixpkgs.nixlore.dev>
In-Reply-To: <569839@nixpkgs.nixlore.dev>
References: <569839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569839#issuecomment-5971315407
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mean upstream maintainers ? or nixpkgs maintainer ? for the former if they wanted to support a different interpreter they would have done it. For the latter, I am annoyed that we report as "broken" a package that is not supported for another lua interpreter. I would like us to do like python: https://github.com/NixOS/nixpkgs/pull/540720
