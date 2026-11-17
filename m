From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesky-pds: use nodejs_24
Date: Tue, 17 Nov 2026 13:18:48 +0000
Message-ID: <589455.rc4600113074@nixpkgs.nixlore.dev>
In-Reply-To: <589455.patch.1d52cf411dd7@nixpkgs.nixlore.dev>
References: <589455@nixpkgs.nixlore.dev> <589455.patch.1d52cf411dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589455#discussion_r4600113074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
> @@ -19,7 +19,7 @@
>  
>  let
>    # upstream bluesky-social/pds uses nodejs 22+ (aims for LTS)

Is this comment now still true?
