From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.*: remove redundant structuredAttrs
Date: Fri, 16 Oct 2026 23:32:07 +0000
Message-ID: <572961.c6226644828@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961#issuecomment-6226644828
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My quick script reported some errors, so i looked up:
> 
>     * `python3Packages.geoarrow-rust` does not exists, it's `python3Packages.geoarrow-rust-{core,io}`
> 
>     * `pleroma-bot` is top level??

I changed the commit messages for those - any other changes required?
