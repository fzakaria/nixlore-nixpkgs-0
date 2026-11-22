From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: update license from gpl2 to npsl
Date: Sun, 22 Nov 2026 12:56:32 +0000
Message-ID: <584828.c7079457724@nixpkgs.nixlore.dev>
In-Reply-To: <584828@nixpkgs.nixlore.dev>
References: <584828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584828#issuecomment-7079457724
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also unsure whether setting `redistributable = true` requires redistributability of the output in _all_ cases. IIRC, there have been cases in the past where we have received permission from vendors to redistribute for our purposes specifically ([the CUDA stuff?](https://discourse.nixos.org/t/nix-flox-nvidia-opening-up-cuda-redistribution-on-nix/69189)).

@jopejoe1 Maybe you can help out, you probably have an opinion on this ^^
