From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Wed, 26 Jul 2023 11:15:39 +0000
Message-ID: <238557.c1651577865@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#issuecomment-1651577865
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Calling `/run/current-system/sw/bin/nixos-version`
> * Calling `/nix/var/nix/profiles/system-$n-link/sw/bin/nixos-version`
> * Calling `/nix/store/xxxxx-nixos-version/bin/nixos-version`

I see test cases :star_struck:
