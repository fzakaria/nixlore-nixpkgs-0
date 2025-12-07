From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rquickshare
Date: Sun, 07 Dec 2025 14:13:02 +0000
Message-ID: <468364.c3622161008@nixpkgs.nixlore.dev>
In-Reply-To: <468364@nixpkgs.nixlore.dev>
References: <468364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468364#issuecomment-3622161008
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess, the maintainers section needs to be updated. It lists "perchun" which is not a valid GitHub user. It probably should be "PerchunPak" I guess.
> 
> AFAIK, no rule says it should be a GitHub username

But then people can't easily ping you. The GitHub issue Template for build failures states that you should mention the maintainers using @ maintainername. 
Furthermore, the automatic update script won't mention you in a PR if the maintainername is not a valid GitHub username.
