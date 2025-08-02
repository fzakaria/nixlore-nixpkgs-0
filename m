From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:43:33 +0000
Message-ID: <430180.rc2249269287@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249269287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
> @@ -81,7 +81,7 @@ python3Packages.buildPythonApplication rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/icloud-photos-downloader/icloud_photos_downloader";
> -    description = "iCloud Photos Downloader";
> +    description = "ICloud Photos Downloader";

Don't change brand name
