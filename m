From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.84.3 -> 1.86.2
Date: Sat, 26 Jul 2025 15:35:31 +0000
Message-ID: <428442.c3122053384@nixpkgs.nixlore.dev>
In-Reply-To: <428442@nixpkgs.nixlore.dev>
References: <428442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428442#issuecomment-3122053384
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Note: The rollout of 1.86.0 for macOS was paused on July 25, 2025, while we investigate a reported regression.
> 
> I'm loathe to merge this while it doesn't build/test for Darwin.
> 
> There are also some reports of broken behavior on Linux: [tailscale/tailscale#16651](https://github.com/tailscale/tailscale/issues/16651)

I think that's fair. I'll change this to a draft PR while we wait for upstream to figure out what's going on.
