From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gccrs, gcobol, ga68: improve support and package
Date: Thu, 02 Jul 2026 13:02:18 +0000
Message-ID: <507407.c4865966292@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407#issuecomment-4865966292
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting `gcobol: fatal error: cannot read spec file 'libgcobol.spec': No such file or directory` at the moment (rebased on master). How do you invoke gcobol?

Compare `tests.gcc.gcobol`.
