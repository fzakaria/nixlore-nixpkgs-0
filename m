From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Mon, 29 Jun 2026 02:01:39 +0000
Message-ID: <528345.rc3488956366@nixpkgs.nixlore.dev>
In-Reply-To: <528345.rc3487038915@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.rc3487038915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3488956366
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix

I'm not sure quite what you mean by this,
Should the package be located in `by-name/_3/3beans`?

From what I've seen, with `by-name/_3/_3proxy` (pname `3proxy`) and `by-name/_7/_7zip-zstd` (pname `7zip-zstd`) it appears that standard practice is to add an _ before the number when a package starts with one. Unless this has changed recently?
