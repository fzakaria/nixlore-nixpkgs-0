From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: support sparse registries
Date: Fri, 07 Aug 2026 19:14:41 +0000
Message-ID: <549664.c5221086442@nixpkgs.nixlore.dev>
In-Reply-To: <549664@nixpkgs.nixlore.dev>
References: <549664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549664#issuecomment-5221086442
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Semi-duplicate of https://github.com/NixOS/nixpkgs/pull/399775

Mmh, sorry, I didn't see that.

> Also, non-sparse registries still exist

I just added the minimum because the need arose for the source build of `proton-pass-cli`.

> I should really work on finishing my own PR, though, since it also cleans up the fetcher quite a bit.

I have some spare time so, I could have a look at your PR and maybe try to fuse them together.
