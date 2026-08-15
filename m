From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: minor updates August 2026
Date: Sat, 15 Aug 2026 09:23:43 +0000
Message-ID: <552752.c5301582419@nixpkgs.nixlore.dev>
In-Reply-To: <552752@nixpkgs.nixlore.dev>
References: <552752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552752#issuecomment-5301582419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `nixosTests.gitlab.gitlab` and thus blocks the `nixos-unstable` channel.  (perfectly reproducible)
Maintainers: @yayayayaka @gabyx @krav @leona-ya @talyz
https://hydra.nixos.org/build/342282553/step/20/log
