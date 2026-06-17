From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Wed, 17 Jun 2026 04:57:35 +0000
Message-ID: <529088.c4726172633@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4726172633
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use home-manager in NixOS with some xdg options enabled in home-manager.

```
$ $env.XDG_DATA_DIRS
/home/mightyiam/.nix-profile/share:/nix/profile/share:/home/mightyiam/.local/state/nix/profile/share:/etc/profiles/per-user/mightyiam/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```
