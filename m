From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: 1.0.3 -> 1.0.4
Date: Wed, 25 Nov 2026 19:23:18 +0000
Message-ID: <593220.rc4699784424@nixpkgs.nixlore.dev>
In-Reply-To: <593220.rc4699726759@nixpkgs.nixlore.dev>
References: <593220@nixpkgs.nixlore.dev> <593220.rc4699726759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593220#discussion_r4699784424
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix

> also feel free to punt this off to a later pr, or for someone else, or whatever

Thanks! I think I'm going to do that for now. There's some divergences between the existing systemd unit and the upstream one that probably deserve a bit of thinking about. I'll circle back to this unless someone else beats me to it.
