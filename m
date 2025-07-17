From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Thu, 17 Jul 2025 22:12:31 +0000
Message-ID: <425977.c3085676369@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3085676369
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's why there are also custom fixes for this already [nix-community/nix-ld](https://github.com/nix-community/nix-ld)
> 
If that's a fix, then I don't see what the problem is. Just use that if you want this functionality in NixOS. There's even [a NixOS module](https://search.nixos.org/options?query=nix-ld) for it, so it shouldn't take very much work to set up.

If it's your users complaining, then I'm sorry for you. They signed up for this behavior when they chose to use NixOS, and IMO it shouldn't be your responsibility to support a nonstandard distro like this.
