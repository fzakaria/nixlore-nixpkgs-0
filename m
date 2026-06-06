From: "0xSA7" <0xSA7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coulomb: fix wrapper injection and missing GUI icons
Date: Sat, 06 Jun 2026 09:05:44 +0000
Message-ID: <526664.c4638055247@nixpkgs.nixlore.dev>
In-Reply-To: <526664@nixpkgs.nixlore.dev>
References: <526664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526664#issuecomment-4638055247
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Aleksanaa, @thtrf, and @drupol,

I've force-pushed the clean commit fixing the Coulomb icons issue. All Linux-based CI checks (the target platform defined in meta.platforms) are passing successfully.

Could a maintainer please review and override/skip the stuck Darwin tests to proceed with the merge? Thanks
