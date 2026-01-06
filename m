From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydrus: no module named "pillow_jxl"
Date: Tue, 06 Jan 2026 10:22:09 +0000
Message-ID: <477403.c3714116868@nixpkgs.nixlore.dev>
In-Reply-To: <477403@nixpkgs.nixlore.dev>
References: <477403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477403#issuecomment-3714116868
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This maintainer line should also be fixed:

https://github.com/NixOS/nixpkgs/blob/1432953962933c95182812923d3e8a4a19c442d5/pkgs/by-name/hy/hydrus/package.nix#L166

The actual GitHub username is D4ndellion, see the original commit that added it: https://github.com/NixOS/nixpkgs/pull/131298/changes/2a8936a081666a032f35717cb273b41d84f43ed1
