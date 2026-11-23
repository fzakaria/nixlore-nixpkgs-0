From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.05] libfontenc: 1.1.9 -> 1.1.10, libxfont_2: 2.0.9 -> 2.0.10
Date: Mon, 23 Nov 2026 18:31:12 +0000
Message-ID: <591621.r6027259473@nixpkgs.nixlore.dev>
In-Reply-To: <591621@nixpkgs.nixlore.dev>
References: <591621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591621#pullrequestreview-6027259473
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

on the {release,staging}-26.05 merge base, built `libfontenc` and `libxfont_2` on all three major platforms. also built several revdeps on x86_64-linux (xvfb, xorg-server, xwayland, xfs). seems fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
