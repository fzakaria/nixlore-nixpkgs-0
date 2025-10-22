From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 22:10:36 +0000
Message-ID: <453957.rc2453463433@nixpkgs.nixlore.dev>
In-Reply-To: <453957.rc2451890028@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.rc2451890028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2453463433
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = {

And from there it went unmaintained for 4 months until I was fed up with it being outdated and created the autoupdater.

I'll add the team now, and we'll see how it goes. At least now you are aware of my concerns.
