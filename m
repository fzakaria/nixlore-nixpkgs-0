From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird2: 2.18 -> 2.18.1
Date: Mon, 13 Apr 2026 18:02:56 +0000
Message-ID: <509498.rc3074877466@nixpkgs.nixlore.dev>
In-Reply-To: <509498.rc3072784404@nixpkgs.nixlore.dev>
References: <509498@nixpkgs.nixlore.dev> <509498.rc3072784404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509498#discussion_r3074877466
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
> @@ -12,14 +12,14 @@
> [...]
> -  version = "2.18";
> +  version = "2.18.1";
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.nic.cz";
>      owner = "labs";
>      repo = "bird";
>      rev = "v${finalAttrs.version}";

Done
