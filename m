From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: 2.12 -> 2.13
Date: Sat, 09 Aug 2025 11:42:44 +0000
Message-ID: <431098.rc2264678672@nixpkgs.nixlore.dev>
In-Reply-To: <431098.patch.3be7b9f72a59@nixpkgs.nixlore.dev>
References: <431098@nixpkgs.nixlore.dev> <431098.patch.3be7b9f72a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431098#discussion_r2264678672
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
> @@ -43,13 +43,13 @@ let
> [...]
>    pname = "tomb";
> -  version = "2.12";
> +  version = "2.13";
>  
>    src = fetchFromGitHub {
>      owner = "dyne";
> -    repo = "Tomb";
> +    repo = "tomb";

**Note for reviewers:**
https://github.com/dyne/Tomb/ -> https://github.com/dyne/tomb/
