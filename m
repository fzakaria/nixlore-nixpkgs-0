From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycbor: 0.6.1 -> 7.0
Date: Tue, 05 May 2026 13:52:01 +0000
Message-ID: <512983.rc3188956543@nixpkgs.nixlore.dev>
In-Reply-To: <512983.rc3188141940@nixpkgs.nixlore.dev>
References: <512983@nixpkgs.nixlore.dev> <512983.rc3188141940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512983#discussion_r3188956543
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinycbor/package.nix b/pkgs/by-name/ti/tinycbor/package.nix
> @@ -1,27 +1,28 @@
> [...]
>    pname = "tinycbor";
> -  version = "0.6.1";
> +  version = "7.0";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "tinycbor";
>      rev = "v${finalAttrs.version}";

thank you!
