From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.llvmlite: 0.45.0 -> 0.46.0; python3Packages.numba: 0.62.0 -> 0.63.1
Date: Fri, 09 Jan 2026 06:30:03 +0000
Message-ID: <478299.c3727411747@nixpkgs.nixlore.dev>
In-Reply-To: <478299@nixpkgs.nixlore.dev>
References: <478299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478299#issuecomment-3727411747
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > you can now use `python3Packages` as attribute name in your commits, unless your change is for specific version of python
> > 
> > 
> > I'm confuse when to use one, before I have lint error when using `python3Packages`.
> 
> you can see https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+python3Packages its pretty common these days
> 
> in the past bug in ofborg prevented builds for python3Packages, if you have linter you can disable that rule now

Thanks. Updated.
