From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update action to create package bumps
Date: Sun, 30 Aug 2026 13:26:14 +0000
Message-ID: <535351.c5468961052@nixpkgs.nixlore.dev>
In-Reply-To: <535351@nixpkgs.nixlore.dev>
References: <535351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535351#issuecomment-5468961052
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be incredibly helpful. I gave up maintaining Darwin packages because keeping them up to date became too frustrating: the bot doesn't update Darwin-only packages (never worked for me at least), and only a few committers review them.

At one point, I was maintaining far too many Darwin packages, and it was always the same two or three committers merging them. The most active one even got tired of seeing my PRs (😂) and left a rather… opinionated comment, which prompted me to take a few months away from nixpkgs to spend more time with family.

If this allows Darwin packages to stay updated with less manual intervention for simple version bumps, I'm completely in favor.
