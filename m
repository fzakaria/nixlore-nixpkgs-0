From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lowdown: 2.0.4 -> 3.0.1
Date: Sat, 04 Apr 2026 12:15:21 +0000
Message-ID: <499793.c4187029655@nixpkgs.nixlore.dev>
In-Reply-To: <499793@nixpkgs.nixlore.dev>
References: <499793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499793#issuecomment-4187029655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `devenv` which is now blocking `*-unstable`.  /cc .meta.maintainers: @domenkozar @sandydoo
https://hydra.nixos.org/build/325315343/nixlog/12/tail
