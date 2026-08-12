From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use pname and version in fetchCargoVendor cargoDeps
Date: Wed, 12 Aug 2026 13:10:34 +0000
Message-ID: <551872.c5267258971@nixpkgs.nixlore.dev>
In-Reply-To: <551872@nixpkgs.nixlore.dev>
References: <551872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551872#issuecomment-5267258971
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i reverted the following to hopefully merge this into master, as this treewide is very  merge-conflict prone. Commit message is updated to reflect this, not but not the PR body to get a more accurate timeline.


* pkgs/by-name/bc/bcachefs-tools/package.nix
* pkgs/by-name/gn/gnome-user-share/package.nix
* pkgs/by-name/li/libkrun/package.nix
* pkgs/by-name/li/librsvg/package.nix
* pkgs/by-name/ll/lldap/package.nix
* pkgs/by-name/ru/rutabaga_gfx/package.nix
* pkgs/development/libraries/gstreamer/rs/default.nix
