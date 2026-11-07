From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: make module and package withUWSM work
Date: Sat, 07 Nov 2026 05:26:31 +0000
Message-ID: <581387.r5810319198@nixpkgs.nixlore.dev>
In-Reply-To: <581387@nixpkgs.nixlore.dev>
References: <581387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581387#pullrequestreview-5810319198
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just noticed, the commit message is formatted as:
> hyprland: make module and package withUWSM work

But as this PR now touches the module, it needs to be formatted with `nixos/` as a prefix, as per the guidance; so it should look like this:
> nixos/hyprland: make module and package withUWSM work

https://github.com/NixOS/nixpkgs/blob/61f608a5d8ff5aa4ff55bf8828b62fb1a17bf933/nixos/README.md?plain=1#L11-L30
