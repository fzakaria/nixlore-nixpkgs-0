From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.9.5 -> 2.9.7
Date: Fri, 17 Apr 2026 13:11:21 +0000
Message-ID: <510388.c4268255505@nixpkgs.nixlore.dev>
In-Reply-To: <510388@nixpkgs.nixlore.dev>
References: <510388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510388#issuecomment-4268255505
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will be difficult to backport due to larger PRs that need backporting as well, like https://github.com/NixOS/nixpkgs/pull/459254/. I'm unsure if the other commits are needed as well to prevent breakage, or if just that update commit suffices.
