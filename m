From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantomas: 7.0.3 -> 7.0.5
Date: Thu, 11 Dec 2025 19:34:39 +0000
Message-ID: <469635.rc2611831438@nixpkgs.nixlore.dev>
In-Reply-To: <469635.patch.7f42a3e85b3f@nixpkgs.nixlore.dev>
References: <469635@nixpkgs.nixlore.dev> <469635.patch.7f42a3e85b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469635#discussion_r2611831438
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
> @@ -2,9 +2,9 @@
>  
>  buildDotnetGlobalTool {
>    pname = "fantomas";
> -  version = "7.0.3";
> +  version = "7.0.5";

This release only appears on https://www.nuget.org/packages/Fantomas/ 
There is no sign of 7.0.5 in the source github repo.
