From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Wed, 18 Mar 2026 09:06:22 +0000
Message-ID: <500152.rc2951921959@nixpkgs.nixlore.dev>
In-Reply-To: <500152.rc2950388464@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.rc2950388464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r2951921959
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapillary_tools/package.nix b/pkgs/by-name/ma/mapillary_tools/package.nix
> @@ -0,0 +1,65 @@
> +{

Are you sure? I thought about this and named it mapillary_tools with an underscore because that is its actual name in contrast to the desktop uploader. See the GitHub README. It seemed to me that one should use dashes to replace spaces but should stick to the original name when it is without spaces
