From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:26:43 +0000
Message-ID: <468782.rc2624793810@nixpkgs.nixlore.dev>
In-Reply-To: <468782.patch.6661f558440b@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.patch.6661f558440b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624793810
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix

Is this better than what you do in the PR above? Would it be better to fetch the patch directly from the PR (https://github.com/ebkr/r2modmanPlus/pull/2024.diff) or even just rename the file in `postPatch`
