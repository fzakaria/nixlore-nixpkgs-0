From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Fri, 02 Oct 2026 08:20:22 +0000
Message-ID: <542483.c5948072772@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5948072772
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this workaround:

https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5099696501

we could add a similar workaround until the new texlive comes out? But it is a problem in general. I had other broken packages in TexLive at some point, and they are a bit hard to fix using Nix.
