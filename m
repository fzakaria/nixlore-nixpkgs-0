From: "edror12" <edror12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellium-desktop: init at 0-unstable-2026-07-23
Date: Mon, 27 Jul 2026 18:27:31 +0000
Message-ID: <546102.c5095202706@nixpkgs.nixlore.dev>
In-Reply-To: <546102@nixpkgs.nixlore.dev>
References: <546102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546102#issuecomment-5095202706
X-GitHub-Login: edror12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This is a renaming of `jellyfin-desktop` and should probably be managed accordingly
> > 
> > 
> > `jellyfin-desktop` is the official desktop client for Jellyfin based on QT, this is a port of [andrewrabert/jellium-desktop](https://github.com/andrewrabert/jellium-desktop?rgh-link-date=2026-07-27T17%3A25%3A39Z) which is unofficial and is based on DEF and MPV
> 
> The `jellyfin-desktop` `.nix` file points to the same repo. Go to that URL and you'll be redirected to jellium-desktop.
> 
> https://github.com/NixOS/nixpkgs/blob/8507ef13c07fc501e802cd01409a63c7372b095c/pkgs/by-name/je/jellyfin-desktop/package.nix#L79
> 
> For context:
> 
> [andrewrabert/jellium-desktop#609](https://github.com/andrewrabert/jellium-desktop/issues/609)
> 
> [andrewrabert/jellium-desktop@cbb8f9a](https://github.com/andrewrabert/jellium-desktop/commit/cbb8f9a29b29945283412f07f32f492099bc8144)

You're right, I wasn't aware of the name change, thanks
