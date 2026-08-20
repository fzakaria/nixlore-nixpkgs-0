From: "Lunitur" <Lunitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 20 Aug 2026 01:28:23 +0000
Message-ID: <544393.c5350054833@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5350054833
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we only have [#544393 (comment)](https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3817389482) and [#544393 (comment)](https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3817384696) left, then we can merge.

About the ports, I put the ones from https://github.com/hgaiser/moonshine/blob/main/nix/module.nix#L224-L234

As for the ones you suggested I don't really have any strong reasons to not add extra ports for compatibility reasons.

Comparing the ports you found out these one need to be added: 27036, 45458, 48010. If you want I will add them.
