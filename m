From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.65.0 -> 0.65.1
Date: Wed, 06 Aug 2025 04:56:44 +0000
Message-ID: <431011.c3157403012@nixpkgs.nixlore.dev>
In-Reply-To: <431011@nixpkgs.nixlore.dev>
References: <431011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431011#issuecomment-3157403012
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > lua53Packages.fzf-lua
> > 
> > 
> > Looks like a regression. Converting to `draft` for now.
> 
> It built for me on x86_64-linux, might just be flaky?

Aha, good point. `master` fails for me as well. Has something to do with my environment, will investigate separately Switched to `ready for review`,
