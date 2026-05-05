From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add extraPackages
Date: Tue, 05 May 2026 00:52:52 +0000
Message-ID: <514937.c4375703053@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937#issuecomment-4375703053
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, yes. Out of the 5 programs you listed, I only use brightnessctl and xwayland-satellite. I don't want the other programs to be in my nix store and being updated when I never use them.

I don't think it's a big deal if the default programs aren't available, I just rollback a generation.
