From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Sun, 18 Oct 2026 12:23:32 +0000
Message-ID: <569940.r5562973848@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940#pullrequestreview-5562973848
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't the commit be split into two commits, one for each update?
> 
> No I think not, that wasn't done for previous versions of these packages
> 
> #560858
> 
> #511735

Please split your commit. Those cited PRs actually do split, it's just the title that makes it look like it's only 1 commit. Other than that, LGTM, it builds on both x86_64-linux and aarch64-linux for me.
