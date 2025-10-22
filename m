From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] servo: 0-unstable-2025-07-30 -> 0.0.1-unstable-2025-10-20
Date: Wed, 22 Oct 2025 15:29:34 +0000
Message-ID: <453957.rc2452501511@nixpkgs.nixlore.dev>
In-Reply-To: <453957.rc2451890028@nixpkgs.nixlore.dev>
References: <453957@nixpkgs.nixlore.dev> <453957.rc2451890028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2452501511
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
> @@ -159,7 +173,6 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = {

I'm reluctant about carrying along a whole team, given that this package has no contributions from any of its members yet. And going forward I'd prefer individuals who care over a team, because I'd rather talk to committed individuals than people who were just added as part of the team.
