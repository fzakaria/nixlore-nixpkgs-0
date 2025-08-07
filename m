From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.9.2 -> 0.10.0
Date: Thu, 07 Aug 2025 09:58:46 +0000
Message-ID: <431565.c3163384492@nixpkgs.nixlore.dev>
In-Reply-To: <431565@nixpkgs.nixlore.dev>
References: <431565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431565#issuecomment-3163384492
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we have to add clapper-enhancers as well when clapper is enabled, like

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/cl/clapper/package.nix#L41-L45

because

> Clapper enhancers are now used to play media from third-party services in-app (https://github.com/GeopJr/Tuba/pull/1308, thanks Rafostar)
