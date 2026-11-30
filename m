From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: set up `/etc` without perl
Date: Mon, 30 Nov 2026 21:03:00 +0000
Message-ID: <595561.c7291843928@nixpkgs.nixlore.dev>
In-Reply-To: <595561@nixpkgs.nixlore.dev>
References: <595561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595561#issuecomment-7291843928
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, the use-case i had for this was keeping perl out of nixos closures that needed setting up etc, to bring the perlless profile within reach in more cases.

> tacking it onto another thing

what did you mean by this? what was this other thing? did you mean my leaving the perl version intact here still? (if so, i basically remembered a similar transitional period from nixos-rebuild-ng.)
