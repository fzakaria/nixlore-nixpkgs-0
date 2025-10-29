From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwltool: 3.1.20250110105449 -> 3.1.20250925164626
Date: Wed, 29 Oct 2025 01:25:20 +0000
Message-ID: <448423.rc2471496227@nixpkgs.nixlore.dev>
In-Reply-To: <448423.patch.532616753d73@nixpkgs.nixlore.dev>
References: <448423@nixpkgs.nixlore.dev> <448423.patch.532616753d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448423#discussion_r2471496227
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
> @@ -1,62 +1,40 @@
>  {
>    lib,
>    fetchFromGitHub,
> -  git,
> +  gitMinimal,

```suggestion
```
