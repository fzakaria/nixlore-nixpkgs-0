From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: CairoMakie can't be successfully installed with nix-packaged julia on linux.
Date: Tue, 10 Feb 2026 09:47:13 +0000
Message-ID: <488756.c3876522789@nixpkgs.nixlore.dev>
In-Reply-To: <488756@nixpkgs.nixlore.dev>
References: <488756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488756#issuecomment-3876522789
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like an upstream issue of Makie (CairoMakie is a part of it) being incompatible with outdated Julia and it seems to be fixed in `master` since Julia is updated there
