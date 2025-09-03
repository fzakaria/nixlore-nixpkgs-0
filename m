From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add uutils-coreutils stdenv (rebased)
Date: Wed, 03 Sep 2025 18:21:42 +0000
Message-ID: <439351.c3250293319@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351#issuecomment-3250293319
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any behavioral differences should be reported to uutils upstream and not be patched or special-cased here.

Okay, I'm fine with adding it if we will not be adding any patches to accommodate it.  Currently that doesn't seem to be the case, though.

> Ubuntu is also [moving to oxidize](https://discourse.ubuntu.com/t/carefully-but-purposefully-oxidising-ubuntu/56995) their distribution as well

For package builds, not just the default install?
