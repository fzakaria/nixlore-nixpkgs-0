From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emulationstation-de
Date: Wed, 25 Jun 2025 10:39:23 +0000
Message-ID: <418681.c3004295937@nixpkgs.nixlore.dev>
In-Reply-To: <418681@nixpkgs.nixlore.dev>
References: <418681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418681#issuecomment-3004295937
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also affected with a 3rd party binary that I use in an FHS env. This is probably going to affect many more (unstable) users in the next few days, who may be using any kind of binarily distributed apps with `steamrun` or custom (FHS) envs.
Should we try to "fix" `freeimage` or move to `distrobox` for such cases?
