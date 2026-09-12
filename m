From: "DazorPlasma" <DazorPlasma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toptop: init at 0.1.3
Date: Sat, 12 Sep 2026 17:02:41 +0000
Message-ID: <555000.c5647366739@nixpkgs.nixlore.dev>
In-Reply-To: <555000@nixpkgs.nixlore.dev>
References: <555000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555000#issuecomment-5647366739
X-GitHub-Login: DazorPlasma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please review [pkgs/README.md](https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md). This project seems to have been created only a month ago with not much activity.
> 
> > Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
> 
> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

I created this package because btop doesn't have IO and gpu util per process (crazy I know). It's been used by only me and people I know. It's not abandoned but simply "done". There's not much to change.

But you're right, I'm gonna close this and keep as a flake for now.
