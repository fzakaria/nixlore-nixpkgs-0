From: "Orbion-J" <Orbion-J@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Fri, 31 Jul 2026 08:34:18 +0000
Message-ID: <542483.c5140960738@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5140960738
X-GitHub-Login: Orbion-J
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Orbion-J](https://github.com/Orbion-J) This is an overlay that you have to use so you can use `texlive` with `minted`. Depending on your setup, you have to add this overlay at a different place in your NixOS configuration.
> 
> https://nixos.org/manual/nixpkgs/unstable/#chap-overlays

I didn't know such things existed, thanks for the tip and the explanation. Now minted works properly !
