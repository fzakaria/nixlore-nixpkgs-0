From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kratos: 25.4.0 -> 26.2.0
Date: Tue, 31 Mar 2026 15:23:17 +0000
Message-ID: <501715.rc3016638259@nixpkgs.nixlore.dev>
In-Reply-To: <501715.rc3015246759@nixpkgs.nixlore.dev>
References: <501715@nixpkgs.nixlore.dev> <501715.rc3015246759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501715#discussion_r3016638259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kratos/package.nix b/pkgs/by-name/kr/kratos/package.nix
> @@ -7,16 +7,16 @@
> [...]
>    pname = "kratos";
> -  version = "25.4.0";
> +  version = "26.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "ory";
>      repo = "kratos";
>      rev = "v${finalAttrs.version}";

Maintainer let us know that they want to change that in future PRs which is fine by me.
