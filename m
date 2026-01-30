From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Fri, 30 Jan 2026 14:02:38 +0000
Message-ID: <482961.rc2746470018@nixpkgs.nixlore.dev>
In-Reply-To: <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev> <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#discussion_r2746470018
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Is it possible to have `gstat = nushell-plugin-gstat;` instead?
